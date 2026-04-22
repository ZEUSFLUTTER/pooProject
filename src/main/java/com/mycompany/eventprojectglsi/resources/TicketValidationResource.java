package com.mycompany.eventprojectglsi.resources;

import service.EvenementService;
import jakarta.ejb.EJB;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.OPTIONS;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

/**
 * API REST de validation des QR codes.
 *
 * Accessible depuis n'importe quel appareil sur le même réseau local grâce
 * aux headers CORS configurés (@OPTIONS + headers sur @POST).
 *
 * URL : http://<IP_SERVEUR>:8080/eventProjectGlsi-1.0-SNAPSHOT/resources/tickets/valider
 *
 * Requête POST (JSON) :  { "qrContent": "EVT-XXXXXXXXXXXX|signature_hmac" }
 * Réponse succès (200) : { "statut":"OK", "evenement":"...", "titulaire":"...", "type":"VIP" }
 * Réponse échec  (409) : { "statut":"ERREUR", "message":"..." }
 * Réponse invalide(400): { "statut":"ERREUR", "message":"Contenu QR manquant." }
 */
@Path("tickets")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class TicketValidationResource {

    @EJB
    private EvenementService evenementService;

    /**
     * Répond aux requêtes pré-vol CORS (OPTIONS) envoyées par les navigateurs
     * avant chaque requête cross-origin (autre appareil sur le réseau).
     */
    @OPTIONS
    @Path("/valider")
    public Response optionsValider() {
        return corsHeaders(Response.ok()).build();
    }

    /**
     * Valide le contenu d'un QR code scanné.
     */
    @POST
    @Path("/valider")
    public Response valider(ValidationRequest req) {
        if (req == null || req.getQrContent() == null || req.getQrContent().isBlank()) {
            return corsHeaders(Response.status(400))
                .entity("{\"statut\":\"ERREUR\",\"message\":\"Contenu QR manquant.\"}")
                .build();
        }

        try {
            String res = evenementService.validerQR(req.getQrContent().trim());

            if (res.startsWith("OK:")) {
                String[] parts = res.substring(3).split("\\|", 3);
                String json = String.format(
                    "{\"statut\":\"OK\",\"evenement\":\"%s\",\"titulaire\":\"%s\",\"type\":\"%s\"}",
                    esc(parts.length > 0 ? parts[0] : ""),
                    esc(parts.length > 1 ? parts[1] : ""),
                    esc(parts.length > 2 ? parts[2] : ""));
                return corsHeaders(Response.ok()).entity(json).build();
            } else {
                String json = String.format(
                    "{\"statut\":\"ERREUR\",\"message\":\"%s\"}", esc(res));
                return corsHeaders(Response.status(409)).entity(json).build();
            }
        } catch (Exception e) {
            String json = "{\"statut\":\"ERREUR\",\"message\":\"Erreur serveur : " + esc(e.getMessage()) + "\"}";
            return corsHeaders(Response.status(500)).entity(json).build();
        }
    }

    // ---- Ajout des headers CORS à une réponse ----
    private Response.ResponseBuilder corsHeaders(Response.ResponseBuilder rb) {
        return rb
            .header("Access-Control-Allow-Origin",  "*")
            .header("Access-Control-Allow-Methods", "POST, OPTIONS")
            .header("Access-Control-Allow-Headers", "Content-Type, Accept");
    }

    // ---- Échappe les caractères JSON dangereux ----
    private String esc(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r");
    }

    /** DTO de la requête. */
    public static class ValidationRequest {
        private String qrContent;
        public String getQrContent() { return qrContent; }
        public void setQrContent(String qrContent) { this.qrContent = qrContent; }
    }
}
