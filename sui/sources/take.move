/*
/// Module: coin
module coin::coin;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module overtake_token::take {
    use sui::coin::{
        Self,
        Coin
    };
    use sui::url;

    public struct TAKE has drop{}

    fun init(otw: TAKE, ctx: &mut TxContext){
        // Initialize the token
        // initial mint = 1billion
        let initial_mint = 1_000_000_000 * 1_000_000_000;
        
        // Create a new coin and mint initial supply
        let coin = create_coin(otw, initial_mint, ctx);
        // admin(creator) has coin
        transfer::public_transfer(coin, ctx.sender());
    }

    /// Create a new coin and mint initial supply
    fun create_coin(otw: TAKE, initial_mint:u64, ctx: &mut TxContext):Coin<TAKE>{
        // Create a new coin
        let (mut treasury_cap,coin_metadata) = coin::create_currency(
            otw,
            9, 
            b"TAKE",
            b"TAKE",
            b"TAKE is the utility token of OVERTAKE, used across key activities while trading on the platform. Its demand is tied to platform usage through a buyback-burn model.",
            option::some(url::new_unsafe_from_bytes(b"https://raw.githubusercontent.com/ottm-labs/overtake-content/refs/heads/main/icons/TAKE.svg")),
            ctx
            );

        // metadata to public immutable
        transfer::public_freeze_object(coin_metadata, );


        // mint initial supply
        let initial_coin = coin::mint<TAKE>(&mut treasury_cap, initial_mint,ctx);
        
        // freeze treasury_cap to make additional mint or burn impossible
        transfer::public_freeze_object(treasury_cap);

        initial_coin
    }


    #[test]
    fun create_coin_test(){
        use sui::{
            test_scenario,
            coin::CoinMetadata
        };

        // Given
        let mut sc = test_scenario::begin(@0x1);
        {
            init(TAKE{},sc.ctx());
        };

        // Check coin metadata
        sc.next_tx(@0x1);
        {
            let coin_metadata = sc.take_immutable<CoinMetadata<TAKE>>();
            assert!(coin_metadata.get_decimals() == 9, 1);
            test_scenario::return_immutable(coin_metadata);
        };
        // Check token balance and transfer enabled
        {
            let mut coin = sc.take_from_sender<Coin<TAKE>>();
            assert!(coin.balance().value() == 1_000_000_000 * 1_000_000_000, 1);
            coin.split_and_transfer(1, @0x2, sc.ctx());
            sc.return_to_sender(coin);
        };

        sc.end();
    }
}