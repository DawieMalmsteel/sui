/*
/// Module: hello_sui
module hello_sui::hello_sui;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module hello_sui::hello {
    // The aliases 'object' (for Self), 'UID', and 'TxContext' are provided by default in Sui Move,
    // so explicit 'use' statements for them as aliases are unnecessary according to diagnostics.
    // Assuming 'object', 'UID', 'TxContext', and 'tx_context' are in scope globally or via implicit imports.

    /// Struct đơn giản để demo object
    public struct HelloObject has key { // Added 'public' visibility as required by Move 2024 edition and to fix "Invalid struct declaration"
        id: UID,
        message: vector<u8>,
    }

    /// Entry function để tạo object
    public fun create_hello(message: vector<u8>, ctx: &mut TxContext) { // Removed 'entry' to address the lint warning about 'public entry'
        let hello = HelloObject {
            id: object::new(ctx),
            message,
        };

        // Object sẽ thuộc về người gọi transaction
        transfer::transfer(hello, tx_context::sender(ctx));
    }
}
