library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_Full_Adder is
end tb_Full_Adder;

architecture sim of tb_Full_Adder is

    signal a, b, cin : STD_LOGIC := '0';
    signal s, cout   : STD_LOGIC;

begin

    DUT: entity work.Full_Adder
        port map(a => a, b => b, cin => cin, s => s, cout => cout);

    process
        variable inp : unsigned(2 downto 0);
        variable exp : unsigned(1 downto 0);
    begin

        for i in 0 to 7 loop
            inp := to_unsigned(i, 3);

            a   <= inp(2);
            b   <= inp(1);
            cin <= inp(0);

            wait for 10 ns;

            -- Expected result
            exp := to_unsigned(
                    to_integer(unsigned'( "0" & a )) +
                    to_integer(unsigned'( "0" & b )) +
                    to_integer(unsigned'( "0" & cin )), 2);

            assert (s = exp(0) and cout = exp(1))
            report "FA FAILED at i=" & integer'image(i)
            severity error;

        end loop;

        report "FULL ADDER PASSED" severity note;
        wait;
    end process;

end sim;