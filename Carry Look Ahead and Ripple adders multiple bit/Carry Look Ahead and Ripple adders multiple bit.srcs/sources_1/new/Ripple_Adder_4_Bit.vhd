library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Ripple_Adder is
    generic (N : integer := 4);
    Port ( 
        a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        cin  : in  STD_LOGIC;
        s    : out STD_LOGIC_VECTOR(N-1 downto 0);
        cout : out STD_LOGIC
    );
end Ripple_Adder;

architecture Behavioral of Ripple_Adder is

    component Full_Adder
        Port ( 
            a, b, cin : in STD_LOGIC;
            s, cout   : out STD_LOGIC
        );
    end component;

    signal c : STD_LOGIC_VECTOR(N downto 0);

begin

    c(0) <= cin;

    GEN_FA: for i in 0 to N-1 generate
        FA_inst: Full_Adder
            port map(
                a    => a(i),
                b    => b(i),
                cin  => c(i),
                s    => s(i),
                cout => c(i+1)
            );
    end generate;

    cout <= c(N);

end Behavioral;