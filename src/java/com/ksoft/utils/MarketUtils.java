/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package com.ksoft.utils;

import com.ibm.icu.text.RuleBasedNumberFormat;
import java.io.Serializable;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.text.DecimalFormat;
import java.text.Normalizer;
import java.text.NumberFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.Properties;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Pattern;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.RequestScoped;
import javax.faces.component.UIComponent;
import javax.faces.context.ExternalContext;
import javax.faces.context.FacesContext;
import javax.faces.validator.ValidatorException;
import javax.naming.InitialContext;
import javax.transaction.UserTransaction;

import org.omnifaces.el.functions.Dates;

@ManagedBean(name = "marketUtil")
@RequestScoped
public class MarketUtils implements Serializable {

    private static final Properties langue;
    private static Date dateDujour;
    private static final String DATE_PATTERN;
    private static final String HOUR_PATTERN;
    private static SimpleDateFormat dateFormatter;
    private static SimpleDateFormat hourFormatter;
    private static SimpleDateFormat dateHeureFormatter;
    private String serverName, dataBaseName, msgErr, paramColor;
    private static String PATH_XML = "C:\\market\\xml";

    public static final String EMAIL_REGEX = "^[-!#$%&'*+/0-9=?A-Z^_a-z{|}~](\\.?[-!#$%&'*+/0-9=?A-Z^_a-z{|}~])*@[a-zA-Z](-?[a-zA-Z0-9])*(\\.[a-zA-Z](-?[a-zA-Z0-9])*)+$";

    static {
        DATE_PATTERN = "dd/MM/yyyy";
        HOUR_PATTERN = "HH:MM:SS";
        dateFormatter = new SimpleDateFormat(DATE_PATTERN);
        hourFormatter = new SimpleDateFormat(HOUR_PATTERN);
        langue = null;
        //        
        dateHeureFormatter = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    }

    public static Date dateDujour() {
        return dateDujour;
    }

    /*
     * Formatter un objet Date en String(date seulement)
     * @param date = date à formatter
     * @return String = date formattée, null (si date à formatter est nulle)
     */
    public static String formatDate(Date date) {
        return (date != null) ? dateFormatter.format(date) : null;
    }

    public String formateDate(String pattern, Date d) {
        if (d != null) {
            SimpleDateFormat formate = new SimpleDateFormat(pattern);
            return formate.format(d);
        } else {
            return null;
        }
    }

    /*
     * Recuperer un objet Date à partir d'une date formattée
     * @param date = date formattée
     * @return Date = Objet date , null (si date formattée est null)
     */
    public static Date parseDate(String date) {
        try {
            return (date != null) ? dateFormatter.parse(date) : null;
        } catch (ParseException ex) {
            Logger.getLogger(MarketUtils.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    public static Date parseDateHeure(String date) {
        try {
            return (date != null) ? dateHeureFormatter.parse(date) : null;
        } catch (ParseException ex) {
            Logger.getLogger(MarketUtils.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    public Date parseDateForSql(Date dt, boolean deb) {
        String dteToString = "";
        if (deb) {
            dteToString = formateDate("yyyy-MM-dd 00:00:00", dt);
        } else {
            dteToString = formateDate("yyyy-MM-dd 23:59:59", dt);
        }
        return parseDateHeure(dteToString);

    }

    public Date parseOneDateForSql(Date dt) {
        String dteToString = "";
        dteToString = formateDate("yyyy-MM-dd", dt);
        return parseDateHeure(dteToString);

    }

    @Deprecated
    public static String getDateFormate(Date date) {
        String dateFormate = null;
        if (date != null) {
            dateFormate = ((date.getDate() < 10) ? ("0" + date.getDate()) : (String.valueOf(date.getDate())));
            dateFormate += "/";
            dateFormate += ((date.getMonth() < 9) ? ("0" + (date.getMonth() + 1)) : (date.getMonth() + 1));
            dateFormate += "/";
            dateFormate += date.getYear() + 1900;
        }
        return dateFormate;
    }

//    @Deprecated
    public static Integer getCalculAge(Date dateDebut, Date dateFin) {
        return Dates.yearsBetween(dateDebut, dateFin);
    }

    public static String fmt(float d) {
        DecimalFormat df = new DecimalFormat("0.00");
        return d == (int) d ? String.format("%d", (int) d) : df.format(d);
    }

    /*
     * Recuperer le nom de la machine locale
     * @return hostName= nom de la machine local
     */
    public static String getLocalHostName() {
        String hostName = null;
        try {
            hostName = InetAddress.getLocalHost().getHostName();
        } catch (UnknownHostException ex) {
            Logger.getLogger(MarketUtils.class.getName()).log(Level.SEVERE, null, ex);
        }
        return hostName;
    }

    public static UserTransaction getUserTransaction() {
        UserTransaction utx;
        try {
            InitialContext context = new InitialContext();
            utx = (UserTransaction) context.lookup("java:comp/UserTransaction");
            return utx;
        } catch (Exception e) {
            return null;
        }
    }

    public static Integer getDayOfMonth(Date date) {
        if (date != null) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(date);
            int day = calendar.get(Calendar.DAY_OF_MONTH);

            return new Integer(day);
        }
        return null;
    }

    public static Date getDateSansHeur(Date date) {
        GregorianCalendar calendar = new GregorianCalendar();
        calendar.setTime(date);
        int annee = MarketUtils.getYear(calendar.getTime());
        int month = calendar.get(GregorianCalendar.MONTH);
        int day = MarketUtils.getDayOfMonth(calendar.getTime());
        GregorianCalendar result = new GregorianCalendar(annee, month, day);
        return result.getTime();
    }

    /*
     *soustraction des jours de la date courant
     */
    public static Date soustraireJour(int nombrJour) {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, -nombrJour);
        return cal.getTime();
    }

    public static Date ajouterJour(int nombrJour) {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, +nombrJour);
        return cal.getTime();
    }

    public static int daysBetween(Date d1, Date d2) {
        return (int) ((d2.getTime() - d1.getTime()) / (1000 * 60 * 60 * 24));
    }

    //Calcul de nombre de mois entre deux dates
    public static int monthBetween(Date d1, Date d2) {
        //
        if (d1.after(d2)) {
            Date tmp = d1;
            d1 = d2;
            d2 = tmp;
        }
        GregorianCalendar calendar1 = new GregorianCalendar();
        GregorianCalendar calendar2 = new GregorianCalendar();
        calendar1.setTime((Date) d1.clone());
        calendar2.setTime((Date) d2.clone());
        int cpt = 0;
//        calendar1.add(GregorianCalendar.MONTH, 1);
        while (calendar1.compareTo(calendar2) < 0) {
            cpt++;
            calendar1.add(GregorianCalendar.MONTH, 1);
        }
        return cpt;
//        
    }

    //Calcul de nombre de mois entre deux dates
    public static int echeanceBetween(Date d1, Date d2, int constante, String unite) {
        //
        if (d1.after(d2)) {
            Date tmp = d1;
            d1 = d2;
            d2 = tmp;
        }
        GregorianCalendar calendar1 = new GregorianCalendar();
        GregorianCalendar calendar2 = new GregorianCalendar();
        calendar1.setTime((Date) d1.clone());
        calendar2.setTime((Date) d2.clone());

        int cpt = 0;
//        calendar1.add(GregorianCalendar.MONTH, 1);
        switch (unite) {
            case "WEEK":
                while (calendar1.compareTo(calendar2) < 0) {
                    cpt++;
                    calendar1.add(GregorianCalendar.WEEK_OF_YEAR, constante);
                }
                break;
            case "MONTH":
                while (calendar1.compareTo(calendar2) < 0) {
                    cpt++;
                    calendar1.add(GregorianCalendar.MONTH, constante);
                }
                break;
            default:
                ////System.out.println("unite inconnu");
                break;
        }

        return cpt;
//        
    }

    public static int nbOfMonthsBetweenTwoDates(Date debut, Date fin) throws Exception {
        //SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        //Date date1 = sdf.parse(dateString1);
        GregorianCalendar gc1 = new GregorianCalendar();
        gc1.setTime(debut);
        //Date date2 = sdf.parse(dateString2);
        GregorianCalendar gc2 = new GregorianCalendar();
        gc2.setTime(fin);
        int gap = 0;
        gc1.add(GregorianCalendar.MONTH, 1);
        while (gc1.compareTo(gc2) <= 0) {
            gap++;
            gc1.add(GregorianCalendar.MONTH, 1);
        }
        return gap;
    }

    public static String convertFirstToMaj(String str) {
        return str = str.substring(0, 1).toUpperCase() + str.substring(1, str.length());
    }

    public static String formaterChaine(int pos, String chaine) {
        String val = new String();

        for (int i = 0; i < pos; i++) {
            val = val + "0";
        }

        if (pos > chaine.length()) {
            val = val.substring(0, pos - chaine.length()).concat(chaine);
        } else {
            val = chaine;
        }
        return val;
    }

    /*
     * Formatter un objet Date en String(date seulement)
     * @param date = date à formatter
     * @return String = date formattée, null (si date à formatter est nulle)
     */
    public static String formatDateToMonth(Date date) {
        SimpleDateFormat formater = new SimpleDateFormat("MMMM");
        return (date != null) ? convertFirstToMaj(formater.format(date)).trim() : null;
    }

    public static String formatDateToYear(Date date) {
        SimpleDateFormat formater = new SimpleDateFormat("YY");
        return (date != null) ? convertFirstToMaj(formater.format(date)).trim() : null;
    }


    /*
     * Formatter un objet Date en String(heure seulement)
     * @param date = date à formatter
     * @return String = date formattée, null (si date à formatter est nulle)
     */
    public static String formatHour(Date date) {
        return (date != null) ? hourFormatter.format(date) : null;
    }

    public static Integer getYear(Date date) {
        if (date != null) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(date);
            int year = calendar.get(Calendar.YEAR);

            return new Integer(year);
        }
        return null;
    }

    public static String pattern(int pos) {
        String pa = new String();
        for (int i = 0; i < pos; i++) {
            pa = pa + "0";
        }
        return pa;
    }

    //Conversion en Lettre
    public static String conversionLettre(BigDecimal montant) {
        com.ibm.icu.text.NumberFormat formatter = new RuleBasedNumberFormat(Locale.FRANCE,
                RuleBasedNumberFormat.SPELLOUT);
        return formatter.format(montant.intValue());
    }

    /*
     * Recuperer le nom du serveur
     * @return nom du serveur
     */
    public static String getApplicationUri() {

        FacesContext ctxt = FacesContext.getCurrentInstance();
        ExternalContext ext = ctxt.getExternalContext();

        return ext.getRequestServerName();

    }

    /**
     * Arrondi a franc
     *
     * @param montant montant a arrondire
     * @param mode mode arrondi
     * @param franc franc arrondi
     * @return
     */
    public static BigDecimal arrondiMicroFina(BigDecimal montant, Integer mode, Integer franc) {
        BigInteger montantReel = montant.setScale(0, BigDecimal.ROUND_HALF_UP).toBigInteger();
        Integer reste = montantReel.mod(new BigInteger("" + franc)).intValue();
        System.err.println("Modulo:" + reste);
        if (reste > 0 && mode == 1) {
            montantReel = montantReel.subtract(new BigInteger("" + reste)).add(new BigInteger("" + franc));
        }
        if (reste > 0 && mode == -1) {
            montantReel = montantReel.subtract(new BigInteger("" + reste));
        }
        if (reste > 0 && mode == 0) {
            montantReel = montantReel;
        }
        return new BigDecimal(montantReel);

    }
    private Date dateDebutAnnée;

    /**
     * Creates a new instance of MicrofinaUtils
     */
    @Deprecated
    public MarketUtils() {
        dateDujour = Calendar.getInstance().getTime();
        dateDebutAnnée = new Date(Calendar.getInstance().getTime().getYear(), 0, 1);

    }

    public Date getDateDujour() {
        //System.out.println(dateDujour);
        return dateDujour;
    }

    public void setDateDujour(Date dateDujour) {
        MarketUtils.dateDujour = dateDujour;
    }

    public Date getDateDebutAnnée() {
        //System.out.println(dateDebutAnnée);
        return dateDebutAnnée;
        //return SimpleDateFormat.getDateInstance().format(dateDebutAnnée);

    }

    public void setDateDebutAnnée(Date dateDebutAnnée) {
        this.dateDebutAnnée = dateDebutAnnée;
    }

    public String getMsgErr() {
        return msgErr;
    }

    public void setMsgErr(String msgErr) {
        this.msgErr = msgErr;
    }

    public boolean dateSysSupUneDate(Date dat) throws Exception {

        boolean ok = false;

        if (this.getDateDujour().after(dat)) {

            ////System.out.println("datejour=" + new HostoUtils().getDateDujour());
            ok = true;
        }

        return ok;
    }

    public boolean dateSysInfUneDate(Date dat) {

        boolean ok = false;

        if (this.getDateDujour().before(dat)) {

            ok = true;
        }

        return ok;

    }

    public boolean dat1InferieurDate2(Date dat1, Date dat2) {

        boolean ok = false;
        if (dat1.before(dat2)) {
            ok = true;
        }
        //System.err.println("OKKKK =" + ok);
        return ok;

    }

    public boolean dateSysEgalUneDate(Date dat) {

        boolean ok = false;

        /*  if (this.getDateService().selectSysDate().equals(dat));
         {
         ok = true;
         }*/
        return ok;
    }

    public void dateSystemInferieurUneDate(FacesContext fc, UIComponent uic, Object o) throws Exception, ValidatorException {

        if (!this.dateSysInfUneDate((Date) o)) {
            this.setMsgErr("La date du jour ne doit pas être inférieure à la date entrée!");

        }
    }

//    public void dateSystemSuperieurUneDate(FacesContext fc, UIComponent uic, Object o) throws ValidatorException, Exception {
//
//        Calendar cal = Calendar.getInstance();
//
//        try {
//            //System.out.println("dateentree avant formatage=" + (Date) o);
//
//            String dateentre = dateFormatter.format(((Date) o));
//
//            //System.out.println("dateentree apres formatage=" + dateentre);
//
//            //System.out.println("datesys=" + this.getDateDujour());
//
//            Date ladate = (Date) this.dateFormatter.parse(dateentre);
//
//            //System.out.println("date avec calendrier=" + ladate);
//
//            cal.setTime(ladate);
//
//            //System.out.println("date avec calendrier 2=" + cal);
//
//            if (!this.controlData(dateentre)) //   if(cal.getTime().equals(null))
//            {
//                //System.out.println("dateentree=" + this.getDateFormate(((Date) o)));
//
//                //    throw new HeadlessException(
//                MessagesManagedBean.afficherMsgError(
//                        langue.getProperty("date") + " "
//                        + langue.getProperty("invalide") + " ",
//                        langue.getProperty("erreur")) // )
//                        ;
//            } else if (!this.dateSysSupUneDate((Date) o)) {
//
//                //   try {
//                //      throw new ValidatorException(
//                MessagesManagedBean.afficherMsgError(
//                        langue.getProperty("la") + " "
//                        + langue.getProperty("date") + " "
//                        + langue.getProperty("nepeutetre") + " "
//                        + langue.getProperty("superieur") + " "
//                        + langue.getProperty("a") + " "
//                        + langue.getProperty("la") + " "
//                        + langue.getProperty("datedujour") + " ",
//                        langue.getProperty("erreur")) //    )
//                        ;
//
//            }
//        } catch (IOException ex) {
//            Logger.getLogger(HostoUtils.class.getName()).log(Level.SEVERE, null, ex);
//
//        }
//
//    }
//
//    public void dateSystemDateSysEgalUneDate(FacesContext fc, UIComponent uic, Object o) throws IOException, Exception {
//
//        if (this.dateSysEgalUneDate((Date) o)) {
//
//            try {
//                throw new ValidatorException(MessagesManagedBean.afficherMsgError(
//                        langue.getProperty("la") + " "
//                        + langue.getProperty("date") + " "
//                        + langue.getProperty("nepeutetre") + " "
//                        + langue.getProperty("egale") + " "
//                        + langue.getProperty("a1") + " "
//                        + langue.getProperty("la") + " "
//                        + langue.getProperty("datedujour") + " ",
//                        langue.getProperty("erreur")));
//
//            } catch (IOException ex) {
//                Logger.getLogger(HostoUtils.class.getName()).log(Level.SEVERE, null, ex);
//
//            }
//        } else if (!this.controlData(this.getDateFormate(((Date) o)))) {
//        }
//    }
    // comparaison entre 2 dates
    public boolean contr2dat(String dat1, String dat2) {

        int i = 0, j = 0, k = 0, l = 0, m = 0, n = 0;
        boolean ok = true;

        String[] tab1 = (dat1.split("/"));
        String[] tab2 = (dat2.split("/"));

        try {
            i = Integer.parseInt(tab1[0]);
            j = Integer.parseInt(tab1[1]);
            k = Integer.parseInt(tab1[2]);

            l = Integer.parseInt(tab2[0]);
            m = Integer.parseInt(tab2[1]);
            n = Integer.parseInt(tab2[2]);
        } catch (NumberFormatException e) {
        }

        if (k > n) {
            ok = false;
        } else if (k == n) {
            if (j > m) {
                ok = false;
            } else if (j == m) {
                if (i > l) {
                    ok = false;
                }
            }
        }

        return ok;
    }

    //verification des valeurs de date
    public boolean controlData(String txt) {

        int i = 0, j = 0, k = 0;
        boolean ok = true;

        String[] tab = (txt.split("/"));

        try {
            i = Integer.parseInt(tab[0]);
            j = Integer.parseInt(tab[1]);
            k = Integer.parseInt(tab[2]);
        } catch (NumberFormatException e) {
        }

        if (i > 31) {
            ok = false;
            //   JOptionPane.showMessageDialog(null,"Svp,le nombre de jours ne doit pas dépasser 31 !","Information",JOptionPane.INFORMATION_MESSAGE);

        } else if (j > 12) {
            ok = false;
            //   JOptionPane.showMessageDialog(null,"Svp,le nombre de mois ne doit pas dépasser 12 !","Information",JOptionPane.INFORMATION_MESSAGE);

        }

        return ok;
    }

    public void dateValideValidator(FacesContext fc, UIComponent uic, Object o) throws Exception {
        /*
         SimpleDateFormat df = new SimpleDateFormat("dd/mm/yyyy");
         try {
         df.format((Date) o);
         } catch (Exception ex) {
        
         MessagesManagedBean.afficherMsgError(
         langue.getProperty("la") + " "
         + langue.getProperty("date") + " "
         + langue.getProperty("nepeutetre") + " "
         + langue.getProperty("inferieur") + " "
         + langue.getProperty("a1") + " "
         + langue.getProperty("la") + " "
         + langue.getProperty("datedujour") + " ",
         langue.getProperty("erreur"));
         }
        
         */
    }

    public static String numBerFormat(BigDecimal somme) {

        NumberFormat numberFormat = NumberFormat.getInstance();

        try {
            return numberFormat.format(somme.doubleValue());

        } catch (Exception e) {

            return "";
        }
    }

    public static String numBerFormatInteger(Integer valeur) {

        NumberFormat numberFormat = NumberFormat.getInstance();
        try {
            return numberFormat.format(valeur.doubleValue());

        } catch (Exception e) {
            return "0";
        }
    }

    public String numBerFormatString(String valeur) {

        NumberFormat numberFormat = NumberFormat.getInstance();
        try {
            return numberFormat.format(Double.valueOf(valeur));

        } catch (Exception e) {
            return "0";
        }
    }


    /*
     * Recuperer le nom du serveur pour pouvoir l'afficher dans une page
     */
    public String getServerName() {
//        FacesContext ctxt = FacesContext.getCurrentInstance();
//        ExternalContext ext = ctxt.getExternalContext();
//        serverName = ext.getRequestServerName();
        //serverName = agenceServiceBean.getServerName();
        return serverName;
    }

    /*
     * Recuperer le nom de la base de donnée en cours.
     */
    public String getDataBaseName() {
        try {
//            dataBaseName = agenceServiceBean.getDatabaseName();
            // dataBaseName = agenceServiceBean.getDataBaseName();
            return dataBaseName;
        } catch (NullPointerException nex) {
            System.err.println("Base par defaut");
            return null;
        }
    }

    /**
     * Pour obtenir la date opération ( la derniere journée ouverte)
     *
     * @return
     */
//    public Date getDateOperation() {
//        try {
//            return journeeService.findLastDayOpened();
//        } catch (Exception e) {
//            return null;
//        }
//    }
    /**
     * addition de la date et le jour
     *
     * @param date
     * @param jour
     * @return
     */
    public static Date additionDateJour(Date date, Integer jour) {
        Calendar c = Calendar.getInstance();
        try {
            c.setTime(date);
            c.set(Calendar.DATE, c.get(Calendar.DATE) + jour);
            return c.getTime();
        } catch (Exception e) {
            e.printStackTrace(System.err);
            return null;
        }
    }

    public static String getPATH_XML() {
        return PATH_XML;
    }

    public static void setPATH_XML(String PATH_XML) {
        MarketUtils.PATH_XML = PATH_XML;
    }

    /*retourne la couleur a affecter aux icones (désactivé ou non) */
    public String iconColor(Boolean b) {
        return b ? "#2d9ae3" : "#CCC";
    }

    /*retourne la couleur a affecter aux menus (désactivé ou non) */
    public String menuColor(Boolean b) {
        return b ? "#666" : "#CCC";
    }

    public String disPlay(Boolean b) {
        return b ? "" : "none";
    }

    public static boolean verifierEmail(String email) {
        return email.matches(EMAIL_REGEX);
    }

    public static String sansAccent(String s) {
        String strTemp = Normalizer.normalize(s, Normalizer.Form.NFD);
        Pattern pattern = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");
        return pattern.matcher(strTemp).replaceAll("");
    }

    public String getParamColor() {
        return paramColor;
    }

    public void setParamColor(String paramColor) {
        this.paramColor = paramColor;
    }

    public static String convertStatusPiece(Boolean status) {
        return status ? "Oui" : "Non";
    }

    public Date getFirstDayInMonth(Date today) {
        Calendar c = Calendar.getInstance();
        //Récupérer le premier jour du mois
        Date debut = null;
        c.setTime(today);
        c.set(c.DAY_OF_MONTH, 1);
        debut = c.getTime();

        return debut;
    }

    public Date getLastDayInMonth(Date today) {
        Calendar c = Calendar.getInstance();
        //Récupérer le dernier jour du mois
        Date fin = null;
        c.setTime(today);
        c.set(Calendar.DAY_OF_MONTH, c.getActualMaximum(Calendar.DAY_OF_MONTH));
//        c.add(today.getMonth(), 1);
//        c.set(Calendar.DAY_OF_MONTH, 1);
//        c.add(c.DATE, -1);
        fin = c.getTime();
        return fin;
    }

    public Date getFirstDayInNextMonth() {
        Calendar c = Calendar.getInstance();
        //Récupérer le premier jour du mois prochain
        Date fin = null;
        c.add(Calendar.MONTH, 1);
        c.set(Calendar.DAY_OF_MONTH, 1);
        fin = c.getTime();

        return fin;
    }

    public Date getFirstDayInPreviousMonth() {
        Calendar c = Calendar.getInstance();
        //Récupérer le premier jour du mois précédent
        Date fin = null;
        c.add(Calendar.MONTH, -1);
        c.set(Calendar.DAY_OF_MONTH, 1);
        fin = c.getTime();

        return fin;
    }

    public Date getFirstDayThreeMonthsLater() {
        Calendar c = Calendar.getInstance();
        //Récupérer le premier jour du 3ème mois plus tard
        Date fin = null;
        c.add(Calendar.MONTH, 3);
        c.set(Calendar.DAY_OF_MONTH, 1);
        fin = c.getTime();

        return fin;
    }

    /*public static Map<Integer, List<Object[]>> lireFichierExcell(InputStream stream) {
     Map<Integer, List<Object[]>> resultat = new HashMap<>();
     try {
     Workbook workbook = WorkbookFactory.create(stream);
     int nombreDeFeuille = (workbook.getNumberOfSheets() - 1);
     //System.out.println("Nomber de feuille : " + nombreDeFeuille);
     Sheet sheet;
     List<Object[]> listeTableau;
     List<Object> listeTmp;
     int compteurFeuille, compteurCellule, i;
     Row ligne;
     Cell cellule;
     for (compteurFeuille = 0; compteurFeuille < nombreDeFeuille; compteurFeuille++) {
     sheet = workbook.getSheetAt(compteurFeuille);
     listeTableau = new ArrayList();
     ligne = sheet.getRow(0);
     compteurCellule = 0;
     //System.out.println("LAST CELLULE NUMBER: " + ligne.getLastCellNum());
     //System.out.println("FIRST CELLULE NUMBER: " + ligne.getFirstCellNum());
     int nombreCellule = ligne.getLastCellNum() - ligne.getFirstCellNum();
     while (ligne != null) {
     listeTmp = new ArrayList();
     for (i = 0; i < nombreCellule; i++) {
     //                        //System.out.println("Index : "+i);
     cellule = ligne.getCell(i);
     if (cellule != null) {
     listeTmp.add(cellule.getStringCellValue());
     }
     }
     listeTableau.add(listeTmp.toArray());
     compteurCellule++;
     ligne = sheet.getRow(compteurCellule);
     }
     resultat.put(compteurFeuille, listeTableau);
     }
     } catch (IOException ex) {
     ex.printStackTrace(System.err);
     } catch (InvalidFormatException ex) {
     ex.printStackTrace(System.err);
     }
     return resultat;
     }*/
    /*public static Map<Integer, List<Object[]>> lireFichierExcell(File fichier) {
     try {
     return HostoUtils.lireFichierExcell(new FileInputStream(fichier));
     } catch (FileNotFoundException ex) {
     ex.printStackTrace(System.err);
     return Collections.EMPTY_MAP;
     }
     }*/

    /* public static void main(String[] args) {
     File fichier = new File("C:\\Users\\USER\\Documents\\doc Suivi évaluation pour SIG\\PTA\\canevas PTBA repris.xlsx");
     Map<Integer, List<Object[]>> resultat = HostoUtils.lireFichierExcell(fichier);
     for (Integer cle : resultat.keySet()) {
     //System.out.println("Nombre de ligne : " + resultat.get(cle).size());
     }
     }*/
//    public void reloadPage(String page) throws IOException {
//        SavedRequest savedRequest = WebUtils.getAndClearSavedRequest(Faces.getRequest());
//        Faces.redirect(savedRequest != null ? savedRequest.getRequestUrl() : page);
//
//    }
    public Date getDateDuJour() {
        return new Date();
    }

    public static String bytesToHex(byte[] b) {
        char hexDigits[] = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A',
            'B', 'C', 'D', 'E', 'F'};
        StringBuffer buffer = new StringBuffer();
        for (int j = 0; j < b.length; j++) {
            buffer.append(hexDigits[(b[j] >> 4) & 0x0f]);
            buffer.append(hexDigits[b[j] & 0x0f]);
        }
        return buffer.toString();
    }

    public static String codeCrypter(String text) throws NoSuchAlgorithmException {
        // TODO code application logic here

        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] code = md.digest(text.getBytes());

        return bytesToHex(code);
    }
}
