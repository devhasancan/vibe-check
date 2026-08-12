# Vibe Check 📊

An intelligent iOS application that leverages Natural Language Processing (NLP) and CoreML 2 to perform real-time sentiment analysis on live Reddit discussions.

## 📌 Executive Summary
Vibe Check was engineered to tap into the pulse of social media by dynamically analyzing the collective sentiment surrounding any given topic or brand. Bypassing modern API paywall restrictions, the application seamlessly integrates with the Reddit Search API. It extracts complex, deeply nested JSON data and feeds it into a custom-trained machine learning model to accurately classify public opinion as Positive, Negative, or Neutral. 

## 🛠 Technical Architecture & Core Competencies

*   **Natural Language Processing (NLP):** Utilized Apple's `NaturalLanguage` and `CoreML` frameworks to evaluate live text strings. Initialized a custom-trained text classifier (`NLModel`) to perform rapid, on-device contextual sentiment predictions.
*   **Dynamic API Integration & Pivot:** Engineered a robust `RedditManager` to interface with the Reddit JSON API, executing asynchronous `URLSession` data tasks. This demonstrates strong adaptability in sourcing alternative data streams when primary endpoints (e.g., Twitter) become inaccessible.
*   **Advanced JSON Parsing:** Implemented highly structured Swift `Codable` protocols to safely decode Reddit's notoriously nested JSON response hierarchy (`data -> children -> data`) into Type-Safe Swift structures.
*   **Feature Engineering:** Intelligently concatenated post titles and body content (`selftext`) into unified strings before ML evaluation, significantly increasing the contextual accuracy of the sentiment prediction.
*   **Strict MVC Architecture:** Maintained a flawless Model-View-Controller structure. The delegation pattern (`RedditManagerDelegate`) is strictly enforced to pass processed classification scores back to the main thread for UI updates, ensuring a completely unblocked and fluid user experience.

## 👨‍💻 Developer Insight
The primary engineering hurdle was adapting to third-party API limitations while maintaining the core objective of live social sentiment analysis. Pivoting to the Reddit API introduced the challenge of handling highly nested, unstructured JSON data containing extensive user-generated text. By constructing rigid `Codable` structs and safely combining text layers, the application ensures that the custom CoreML NLP model receives rich, contextually complete data for maximum classification accuracy, all while maintaining strict thread safety on the UI layer.
