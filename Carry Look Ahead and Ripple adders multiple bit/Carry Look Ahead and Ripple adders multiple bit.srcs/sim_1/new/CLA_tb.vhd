library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_CLA_Adder is
end tb_CLA_Adder;

architecture sim of tb_CLA_Adder is

    constant N : integer := 4;

    signal a, b : STD_LOGIC_VECTOR(N-1 downto 0) := (others => '0');
    signal cin  : STD_LOGIC := '0';
    signal s    : STD_LOGIC_VECTOR(N-1 downto 0);
    signal cout : STD_LOGIC;

begin

    DUT: entity work.CLA_Adder
        generic map(N => N)
        port map(a => a, b => b, cin => cin, s => s, cout => cout);

    process
        variable exp : unsigned(N downto 0);
    begin

    wait for 10 ns;  -- allow stabilization first
        for c in 0 to 1 loop

            if c = 0 then
                cin <= '0';
            else
                cin <= '1';
            end if;

            for i in 0 to (2**N - 1) loop
                for j in 0 to (2**N - 1) loop

                    a <= std_logic_vector(to_unsigned(i, N));
                    b <= std_logic_vector(to_unsigned(j, N));

                    wait for 10 ns;

                    exp := to_unsigned(i, N+1) +
                           to_unsigned(j, N+1) +
                           to_unsigned(c, N+1);

                    assert (s = std_logic_vector(exp(N-1 downto 0)) and cout = exp(N))
                    report "CLA FAILED: a=" & integer'image(i) &
                           " b=" & integer'image(j)
                    severity error;

                end loop;
            end loop;
        end loop;

        report "CLA ADDER PASSED" severity note;
        wait;
    end process;

end sim;