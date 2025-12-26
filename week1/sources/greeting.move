module week1::greeting {
    use sui::object::{Self, UID};
    use sui::tx_context::TxContext;
    use sui::transfer;
    use std::string::String;

    public struct Greeting has key {
        id: UID,
        text: String,
    }

    entry fun new(ctx: &mut TxContext) {
        let greeting = Greeting {
            id: object::new(ctx),
            text: std::string::utf8(b"Hello Sui!"),
        };
        transfer::share_object(greeting);
    }
}
