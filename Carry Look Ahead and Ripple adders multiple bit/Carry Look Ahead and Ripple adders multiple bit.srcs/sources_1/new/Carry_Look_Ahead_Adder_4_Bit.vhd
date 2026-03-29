library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CLA_Adder is
    generic (N : integer := 4);
    Port ( 
        a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        cin  : in  STD_LOGIC;
        s    : out STD_LOGIC_VECTOR(N-1 downto 0);
        cout : out STD_LOGIC
    );
end CLA_Adder;

architecture Behavioral of CLA_Adder is

    signal g, p : STD_LOGIC_VECTOR(N-1 downto 0);
    signal c    : STD_LOGIC_VECTOR(N downto 0);
    signal c11,c21,c22,c31,c32,c33,c41,c42,c43,c44 : STD_LOGIC;
begin

    -- Initial carry
    c(0) <= cin;

    -- gerate & pagate
    g_GP: for i in 0 to N-1 generate
        g(i) <= a(i) and b(i);
        p(i) <= a(i) xor b(i);
    end generate;

    -- Carry Logic (still sequential dependency but clean)
c11<=cin and p(0);
c21<=g(0) and p(1);
c22<=p(1) and p(0) and cin;
c31<=p(2) and g(1);
c32<=p(2) and p(1) and g(0);
c33<=p(2) and p(1) and p(0) and cin;
c41<=p(3) and g(2);
c42<=p(3) and p(2) and g(1);
c43<=p(3) and p(2) and p(1) and g(0);
c44<=p(3) and p(2) and p(1) and p(0) and cin;

c(1)<=g(0) or c11;
c(2)<=g(1) or c21 or c22;
c(3)<=g(2) or c31 or c32 or c33;
c(4)<=g(3) or c41 or c42 or c43 or c44;

    -- Sum
    g_SUM: for i in 0 to N-1 generate
        s(i) <= p(i) xor c(i);
    end generate;

    cout <= c(N);

end Behavioral;