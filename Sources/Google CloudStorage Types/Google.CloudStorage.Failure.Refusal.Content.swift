import JSON
import JSON_Macros

extension Google.CloudStorage.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.CloudStorage.Failure.Explanation
    }
}
