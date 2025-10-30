# Hoen Scanner Microservice

A Dropwizard-based microservice for searching hotels and rental cars in the Hoen Archipelago.

## Prerequisites

- Java 19 or higher
- Maven 3.6 or higher

## Project Structure

```
src/
├── main/
│   ├── java/com/skyscanner/
│   │   ├── HoenScannerApplication.java    # Main application class
│   │   ├── HoenScannerConfiguration.java  # Configuration class
│   │   ├── Search.java                    # Search request model
│   │   ├── SearchResult.java              # Search result model
│   │   └── SearchResource.java            # REST endpoint
│   └── resources/
│       ├── hotels.json                    # Hotel data
│       └── rental_cars.json               # Rental car data
config.yml                                 # Application configuration
```

## Running the Application

### Option 1: Using the batch file
```bash
run.bat
```

### Option 2: Manual steps
1. Build the project:
   ```bash
   mvn clean package -DskipTests
   ```

2. Run the application:
   ```bash
   java -jar target/hoen-scanner-1.0-SNAPSHOT.jar server config.yml
   ```

The application will start on port 8080.

## Testing the API

### Using the HTML Test Page
1. Open `test.html` in your browser
2. Enter a city name (try: petalborough, rustburg, shaleport)
3. Click Search

### Using curl
```bash
curl -X POST http://localhost:8080/search \
  -H "Content-Type: application/json" \
  -d '{"city": "petalborough"}'
```

### Using Postman
1. Create a new POST request to `http://localhost:8080/search`
2. Set Content-Type header to `application/json`
3. Set body to raw JSON: `{"city": "petalborough"}`

## Available Cities

- **petalborough** - 3 hotels, 2 rental car services
- **rustburg** - 2 hotels, 2 rental car services  
- **shaleport** - 3 hotels, 2 rental car services

## API Endpoints

### POST /search
Searches for hotels and rental cars in a specific city.

**Request Body:**
```json
{
  "city": "petalborough"
}
```

**Response:**
```json
[
  {
    "city": "petalborough",
    "kind": "hotel",
    "title": "The Petalborough Grand Hotel"
  },
  {
    "city": "petalborough",
    "kind": "rental_car",
    "title": "Petalborough Car Rentals"
  }
]
```
