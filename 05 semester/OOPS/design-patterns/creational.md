---
subject: OOPS
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Factory
Defines an **INTERFACE** for creating objects but lets sub-classes decide which object to instantiate. promotes loose coupling by delegating object creation to a method, making system flexible and extensible.
- felxible object creation
- easy addition of new product types and improves maintainability and adaptibility in runtime.
**Example -** payment system, game development, notification system.
```java
interface Payment {
    public void pay(int amount, String sender);
}

/* Every business logic should be here */
class UpiPayment implements Payment {
    public void pay(int amount, String sender) {
        System.out.printf("%d amount paid by %s", amount, sender);
    }
}

class CardPayment implements Payment {
    public void pay(int amount, String sender) {
        System.out.printf("%d amount paid by %s", amount, sender);
    }
}

class CashPayment implements Payment {
    public void pay(int amount, String sender) {
        System.out.printf("%d amount paid by %s", amount, sender);
    }
}

/* factory processes your payment methods according to the choices */
class PaymentFactory {
    public static Payment processPayment(String choice) {

        return switch(choice.toUpperCase()) {
            case "UPI" -> new UpiPayment();
            case "CARD" -> new CardPayment();
            case "CASH" -> new CashPayment();
            default -> throw new IllegalArgumentException("what ?");
        };
    }
}

class PaymentService {
    public void pay(String choice, int amount, String sender){
        Payment payment = PaymentFactory.processPayment(choice);
        payment.pay(amount, choice);
    }
}

public class FactoryPattern {
    public static void main(String[] args) {
        PaymentService service = new PaymentService();

        service.pay("UPI", 1000, "Samik");
        service.pay("CASH", 3000, "Samik");
        service.pay("CARD", 25000, "Samik");
    }
}
```
# Singleton
# Builder
provides a step by step approach to **constructing complex objects.** It separates the construction process from the object's representation, enabling the same method to create different variations of an object.
- Encapsulates object construction logic in separate builder class - flexible and controlled creation.
- Creation of different variations of a product using same construction process.
**Example -** 
```java
public final class HttpRequest {
    // Required
    private final String url;
    private final String method;
    // Optional
    private final Map<String, String> headers;
    private final String body;
    private final int timeoutMillis;
    private final boolean followRedirects;

    private HttpRequest(Builder builder) {
        this.url             = builder.url;
        this.method          = builder.method;
        this.headers         = Collections.unmodifiableMap(builder.headers);
        this.body            = builder.body;
        this.timeoutMillis   = builder.timeoutMillis;
        this.followRedirects = builder.followRedirects;
    }

    public String getUrl()          { return url; }
    public String getMethod()       { return method; }
    public String getBody()         { return body; }
    public int getTimeoutMillis()   { return timeoutMillis; }
    public boolean isFollowRedirects() { return followRedirects; }

    @Override
    public String toString() {
        return method + " " + url + " (timeout=" + timeoutMillis + "ms)";
    }

    // ---- Builder ----
    public static class Builder {
        private final String url;    // required
        private final String method; // required
        private Map<String, String> headers = new HashMap<>();
        private String body;
        private int timeoutMillis   = 5000;  // default
        private boolean followRedirects = true;

        public Builder(String url, String method) {
            if (url == null || url.isBlank())    
	            throw new IllegalArgumentException("url required");
            if (method == null || method.isBlank()) 
	            throw new IllegalArgumentException("method required");
            this.url    = url;
            this.method = method;
        }

        public Builder header(String key, String value) {
            this.headers.put(key, value);
            return this;
        }

        public Builder body(String body) {
            this.body = body;
            return this;
        }

        public Builder timeoutMillis(int ms) {
            if (ms <= 0) 
	            throw new IllegalArgumentException("timeout must be positive");
            this.timeoutMillis = ms;
            return this;
        }

        public Builder noRedirects() {
            this.followRedirects = false;
            return this;
        }

        public HttpRequest build() {
            return new HttpRequest(this);
        }
    }

    public static void main(String[] args) {
        HttpRequest request = new HttpRequest
		        .Builder("https://api.example.com/users", "POST")
                .header("Authorization", "Bearer token123")
                .header("Content-Type", "application/json")
                .body("{\"name\":\"Alice\"}")
                .timeoutMillis(10_000)
                .noRedirects()
                .build();

        System.out.println(request);
        // POST https://api.example.com/users (timeout=10000ms)
    }
}
```

## Related files
- [[OOPS-chapter-1]]
- [[OOPS-chapter-2]]
- [[OOPS-chapter-3]]
- [[OOPS-chapter-4]]
- [[OOPS-chapter-5]]
- [[OOPS-syllabys]]
- [[behavioural]]
- [[structural]]
- [[OOP-Answers]]
- [[OOPS-QB]]
- [[OOPS-Questions]]
