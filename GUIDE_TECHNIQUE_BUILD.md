# 🔧 GUIDE TECHNIQUE - DÉPENDANCES & BUILD

**Version du document**: 1.0
**Compatibilité**: Java 21 LTS + Maven 3.8+ + GlassFish 7.0.0+

---

## STRUCTURE POM.XML - DÉTAIL COMPLET

### 1. Propriétés du projet

```xml
<properties>
    <!-- Encodage UTF-8 obligatoire pour caractères français/accents -->
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>

    <!-- Java 21 LTS - nécessaire pour virtual threads et records -->
    <maven.compiler.source>21</maven.compiler.source>
    <maven.compiler.target>21</maven.compiler.target>

    <!-- Jakarta EE 10 - dernière version stable (JSF 4.0, JPA 3.1, CDI 4.0) -->
    <jakartaee>10.0.0</jakartaee>

    <!-- Force recompilation complète = évite "Nothing to compile" bug GlassFish -->
    <maven.compiler.useIncrementalCompilation>false</maven.compiler.useIncrementalCompilation>
</properties>
```

### 2. Dépendances - Analyse détaillée

#### 🏛️ Jakarta EE 10

```xml
<dependency>
    <groupId>jakarta.platform</groupId>
    <artifactId>jakarta.jakartaee-api</artifactId>
    <version>10.0.0</version>
    <scope>provided</scope>  <!-- Fourni par GlassFish -->
</dependency>
```

**Inclut**:
- `jakarta.annotation` - @PostConstruct, @PreDestroy
- `jakarta.faces` - JSF 4.0 (expressions JSF, facelet tags)
- `jakarta.inject` - @Inject, @Named (CDI)
- `jakarta.persistence` - @Entity, @Stateless, JPA
- `jakarta.ejb` - EJB 4.0 (transactions, composants serveur)

**Pourquoi provided?** GlassFish fournit ces APIs au démarrage. Les inclure dans le WAR causerait des conflits de classe.

---

#### 📝 Lombok

```xml
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.44</version>
    <scope>provided</scope>
</dependency>
```

**Fonctionnalités utilisées**:
- `@Data` → Génère getters, setters, equals(), hashCode(), toString()
- `@NoArgsConstructor` → Constructeur sans arguments (pour JPA)
- `@AllArgsConstructor` → Constructeur avec tous les champs
- `@Getter/@Setter` → Accesseurs spécifiques

**Exemple** (avant/après):

```java
// Avant Lombok
public class Ticket {
    private Long id;
    private String reference;

    public Ticket() {}

    public Ticket(Long id, String reference) {
        this.id = id;
        this.reference = reference;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    // ... x10 lignes
}

// Après Lombok
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Ticket {
    private Long id;
    private String reference;
}
// Même fonctionnalité, 50% moins de code
```

**Installation IDE**:
```bash
# NetBeans
Tools > Plugins > Available Plugins > "Lombok" > Install

# IntelliJ
File > Settings > Plugins > Marketplace > "Lombok" > Install
```

---

#### 🎨 PrimeFaces 15.0.13

```xml
<dependency>
    <groupId>org.primefaces</groupId>
    <artifactId>primefaces</artifactId>
    <version>15.0.13</version>
    <classifier>jakarta</classifier>  <!-- IMPORTANT: préfixe "jakarta" -->
    <exclusions>
        <!-- Exclure les dépendances JSF vieilles (javax.*) -->
        <exclusion>
            <groupId>javax.servlet</groupId>
            <artifactId>*</artifactId>
        </exclusion>
        <exclusion>
            <groupId>javax.faces</groupId>
            <artifactId>*</artifactId>
        </exclusion>
    </exclusions>
</dependency>
```

**Composants fournis**:
- `<p:inputText>` - Champs texte avec validation
- `<p:commandButton>` - Boutons JSF avec postback AJAX
- `<p:growl>` - Notifications toaster
- `<p:dialog>` - Dialogues modales
- `<p:tabView>` - Onglets (utilisé dans scan_qr.xhtml)
- `<p:fileUpload>` - Upload fichiers
- `<p:dataTable>` - Tableaux avec pagination

**Classifier "jakarta"**:
- ✅ Compatible Jakarta EE 10 (javax → jakarta namespace)
- ❌ Incompatible avec javax.* (nécessite exclure)

---

#### 📦 ZXing - Génération QR Codes

```xml
<dependency>
    <groupId>com.google.zxing</groupId>
    <artifactId>core</artifactId>
    <version>3.5.2</version>
</dependency>
<dependency>
    <groupId>com.google.zxing</groupId>
    <artifactId>javase</artifactId>
    <version>3.5.2</version>
</dependency>
```

**Utilisation** (QRCodeGenerator.java):

```java
import com.google.zxing.BarcodeFormat;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;

byte[] qrPng = QRCodeGenerator.generer("EVT-ABC123", 300);
// Retourne PNG 300x300 pixels
```

**Format ZXing utilisé**:
- Code-barres : QR_CODE (2D matrix)
- Taille : 300x300 pixels
- Correction erreur : Level H (11% de perte tolérée)
- Contenu: `reference|hmac-signature`
- Sortie: PNG dans ByteArrayOutputStream

**Architecture**:
- `core` : Moteur d'encodage (classe BitMatrix)
- `javase` : Intégration Java SE (MatrixToImageWriter)

---

#### 🔐 BCrypt - Hachage Mots de Passe

```xml
<dependency>
    <groupId>org.mindrot</groupId>
    <artifactId>jbcrypt</artifactId>
    <version>0.4</version>
</dependency>
```

**Utilisation** (PasswordUtils.java):

```java
import org.mindrot.bcrypt.BCrypt;

// Hachage
String hash = BCrypt.hashpw(plainPassword, BCrypt.gensalt(12));

// Vérification
boolean match = BCrypt.checkpw(plainPassword, hash);
```

**Avantages BCrypt**:
- ✅ Salt aléatoire intégré
- ✅ Coût configurable (itérations)
- ✅ Résistant à GPU cracking
- ✅ Pas de dépendance extérieure

---

#### 💾 MySQL JDBC Driver

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.3.0</version>
</dependency>
```

**Configuration GlassFish** (JNDI resource):

```xml
<!-- glassfish-resources.xml -->
<jdbc-connection-pool
    name="EventPool"
    datasource-classname="com.mysql.jdbc.jdbc2.optional.MysqlDataSource">
    <property name="serverName" value="localhost"/>
    <property name="portNumber" value="3306"/>
    <property name="databaseName" value="eventplatform_db"/>
    <property name="user" value="eventuser"/>
    <property name="password" value="eventpass123"/>
</jdbc-connection-pool>

<jdbc-resource
    jndi-name="jdbc/jpa"
    pool-name="EventPool"/>
```

**Versions compatible**:
| Connector | MySQL | Java |
|-----------|-------|------|
| 8.3.0 | 8.0+ | 11+ ✅ |
| 8.2.0 | 8.0+ | 11+ |
| 5.1.49 | 5.7 | 8+ (legacy) |

---

### 3. Plugins Maven

#### maven-compiler-plugin

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-compiler-plugin</artifactId>
    <version>3.11.0</version>
    <configuration>
        <source>21</source>
        <target>21</target>
        <encoding>UTF-8</encoding>
        <useIncrementalCompilation>false</useIncrementalCompilation>

        <!-- Lombok processeur annotation -->
        <annotationProcessorPaths>
            <path>
                <groupId>org.projectlombok</groupId>
                <artifactId>lombok</artifactId>
                <version>1.18.44</version>
            </path>
        </annotationProcessorPaths>
    </configuration>
</plugin>
```

**Phases Maven**:
1. **clean** → Supprime `target/`
2. **compile** → Javac compile avec processeur Lombok
3. **test** → Exécute tests JUnit
4. **package** → Crée WAR
5. **install** → Ajoute au repo local

---

#### maven-war-plugin

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-war-plugin</artifactId>
    <version>3.3.2</version>
    <configuration>
        <failOnMissingWebXml>false</failOnMissingWebXml>
        <!-- Permet web.xml optionnel (web-app 2.5+) -->
    </configuration>
</plugin>
```

**Contenu généré**:
```
eventProjectGlsi-1.0-SNAPSHOT.war/
├── WEB-INF/
│   ├── classes/       ← .class compilés
│   ├── lib/           ← Dépendances JAR
│   ├── web.xml        ← Descripteur web
│   └── glassfish-web.xml
├── META-INF/
│   └── MANIFEST.MF
└── [Ressources statiques et XHTML]
```

---

#### maven-clean-plugin

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-clean-plugin</artifactId>
    <version>3.3.2</version>
    <executions>
        <execution>
            <id>auto-clean</id>
            <phase>initialize</phase>  <!-- Avant compile -->
            <goals>
                <goal>clean</goal>
            </goals>
        </execution>
    </executions>
</plugin>
```

**Solve**: Bug "Nothing to compile - all classes are up to date" → Anciennes classes .class confondent Maven

---

## COMMANDES BUILD COURANTES

### 1. Build dev (compilation + test)

```bash
# Compiler + tester + packager
mvn clean compile package

# Résultats
# [INFO] Building jar: target/eventProjectGlsi-1.0-SNAPSHOT.war
# [INFO] BUILD SUCCESS
```

### 2. Déployer sur GlassFish

#### Méthode 1: NetBeans (recommandée)

```
Right-click projet > Clean and Build
Right-click projet > Run Project (F6)
```

#### Méthode 2: Manual Deployment

```bash
# Arrêter GlassFish
asadmin stop-domain domain1

# Undeploy l'ancienne version
asadmin undeploy eventProjectGlsi-1.0-SNAPSHOT

# Copier WAR
cp target/eventProjectGlsi-1.0-SNAPSHOT.war \
   $GLASSFISH_HOME/glassfish/domains/domain1/autodeploy/

# Redémarrer
asadmin start-domain domain1
```

#### Méthode 3: Admin Console

```
http://localhost:4848 (Admin Console)
→ Applications → Deploy
→ Upload: target/eventProjectGlsi-1.0-SNAPSHOT.war
→ Click Deploy
```

### 3. Vérifier compilation

```bash
# Juste compiler (pas package)
mvn clean compile

# Lister les classes compilées
find target/classes -name "*.class" | head -20

# Vérifier dépendances
mvn dependency:tree
```

---

## CONFIGURATION GlassFish 7

### 1. Pool JDBC - Panel Web Admin

**URL**: `http://localhost:4848`

**Cheminement**:
```
Resources → JDBC → JDBC Connection Pools → New
```

**Formulaire**:
```
Pool Name:              EventPool
Resource Type:          javax.sql.DataSource
Database Vendor:        MySQL
Driver Classname:       com.mysql.cj.jdbc.Driver
```

**Advanced Properties**:
```
URL:                    jdbc:mysql://localhost:3306/eventplatform_db
User:                   eventuser
Password:               eventpass123
```

### 2. JNDI Resource

**Cheminement**:
```
Resources → JDBC → JDBC Resources → New
```

**Formulaire**:
```
JNDI Name:              jdbc/jpa
Connection Pool Name:   EventPool
```

### 3. Vérifier configuration

```bash
# Test connexion depuis GlassFish CLI
asadmin ping-connection-pool EventPool

# Résultat
# Command ping-connection-pool executed successfully.
```

---

## STRUCTURE RÉPERTOIRE MAVEN

```
GestionEvenement/
│
├── pom.xml                      ← Dépendances + build config
│
├── src/
│   ├── main/
│   │   ├── java/                ← Code source
│   │   │   ├── controller/      ← JSF ManagedBeans
│   │   │   ├── service/         ← Logique métier (@Stateless)
│   │   │   ├── dao/             ← Data Access Objects
│   │   │   ├── entities/        ← @Entity JPA
│   │   │   ├── utils/           ← Utilitaires (QRCodeGenerator)
│   │   │   └── com/mycompany/eventprojectglsi/resources/  ← REST (@Path)
│   │   │
│   │   ├── resources/
│   │   │   └── META-INF/
│   │   │       └── persistence.xml  ← Configuration JPA
│   │   │
│   │   └── webapp/              ← Ressources web
│   │       ├── WEB-INF/
│   │       │   ├── template.xhtml    ← Template principal
│   │       │   ├── public_template.xhtml
│   │       │   ├── web.xml           ← Descripteur web
│   │       │   ├── beans.xml         ← Config CDI
│   │       │   └── glassfish-web.xml ← Config GlassFish
│   │       │
│   │       ├── *.xhtml          ← Pages JSF
│   │       └── resources/css/   ← Feuilles style
│   │
│   └── test/
│       └── java/                ← Tests JUnit (optionnel)
│
├── target/                      ← Build artifacts
│   ├── classes/                 ← .class compilés
│   ├── eventProjectGlsi-1.0-SNAPSHOT.war
│   └── ...
│
└── files/                       ← Documentation
    ├── eventplatform_database.sql
    ├── guide_deploiement_GestionEvenement.docx
    └── ...
```

---

## CHECKLIST INSTALLATION

### ✅ Prérequis système

```bash
# 1. Java 21 LTS
java -version
# openjdk version "21.0.x" 2023-09-19 LTS

# 2. Maven 3.8+
mvn --version
# Apache Maven 3.8.6

# 3. GlassFish 7.0+
# $GLASSFISH_HOME/glassfish/bin/asadmin --version
```

### ✅ Configuration BD

```bash
# 1. MySQL 8.0+ démarré
mysql --version
# mysql  Ver 8.x.x

# 2. Base de données créée
mysql -u root -p -e "SELECT * FROM eventplatform_db.ticket LIMIT 1;"

# 3. Pool JDBC configuré
asadmin ping-connection-pool EventPool
```

### ✅ Build & Deploy

```bash
# 1. Compiler
mvn clean compile

# 2. Packager
mvn package

# 3. Déployer WAR
asadmin deploy target/eventProjectGlsi-1.0-SNAPSHOT.war

# 4. Vérifier déploiement
curl http://localhost:8080/eventProjectGlsi-1.0-SNAPSHOT/index.xhtml
```

---

## TROUBLESHOOTING COURANT

### ❌ "Nothing to compile - all classes are up to date"

**Cause**: Bug Maven + GlassFish (cache des .class)

**Solution**:
```bash
rm -rf target/
mvn clean compile

# Ou en NetBeans
# Right-click > Clean and Build (force complete rebuild)
```

### ❌ ViewExpiredException

**Cause**: Session expirée ou @ViewScoped mal utilisé

**Solution**:
```bash
# Clear GlassFish temp
rm -rf $GLASSFISH_HOME/glassfish/domains/domain1/osgi-cache/
rm -rf $GLASSFISH_HOME/glassfish/domains/domain1/generated/

# Redémarrer GlassFish
asadmin restart-domain domain1
```

### ❌ "Cannot load driver class: com.mysql.cj.jdbc.Driver"

**Cause**: Dépendance MySQL JDBC manquante du pool

**Solution**:
```bash
# Vérifier dépendance Maven
mvn dependency:tree | grep mysql

# Dépendance correcte dans pom.xml:
# <version>8.3.0</version>
```

### ❌ Localhost:4848 inaccessible

**Cause**: GlassFish pas démarré

**Solution**:
```bash
# Vérifier statut
asadmin list-domains

# Démarrer
asadmin start-domain domain1

# Accès Admin Console
# http://localhost:4848
# Compte: admin / changeit (par défaut)
```

---

## OPTIMISATIONS PERFORMANCE

### 1. Index DB

```sql
-- Optimiser requêtes ticket
CREATE INDEX idx_ticket_client ON ticket(client_id);
CREATE INDEX idx_ticket_reference ON ticket(reference);
CREATE INDEX idx_ticket_evenement ON ticket(evenement_id);
```

### 2. Connection Pooling

GlassFish pool settings (Admin Console):

```
Initial Pool Size:      10
Max Pool Size:          32
Max Wait Time (ms):     5000
Idle Timeout (sec):     900
Pool Resize Quantity:   2
```

### 3. JPA Lazy Loading

```java
@Entity
public class Evenement {
    @ManyToMany(fetch = FetchType.LAZY)  // Charge que si accédé
    private List<Ticket> tickets;
}
```

---

**Dernière maj**: 2026-04-22
**Auteur**: DevOps Team GLSI
**Version Maven**: 3.8.6+
**Java Target**: 21 LTS
