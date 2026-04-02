with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

package body Assgn is 
   package Rand is new Ada.Numerics.Discrete_Random(Integer);
procedure Init_Array (Arr: in out BINARY_ARRAY) is 
Gen : Rand.Generator;
temp : BINARY_NUMBER;
begin
   for I in Arr'Range loop
      temp := Rand.Random(Gen) mod 2;
      Arr(I) := temp;
   end loop;
end Init_Array;


procedure Reverse_Bin_Arr (Arr : in out BINARY_ARRAY) is
   Temp : BINARY_NUMBER;
begin
for I in Arr'First .. Arr'First + (Arr'Length / 2) - 1 loop
   Temp := Arr(I);
   Arr(I) := Arr(Arr'Last - (I - Arr'First));
   Arr(Arr'Last - (I - Arr'First)) := Temp;
end loop;
end Reverse_Bin_Arr;


procedure Print_Bin_Arr (Arr : in BINARY_ARRAY) is
begin
   for I in reverse Arr'Range loop
      Put(Integer'Image(Arr(I)));
   end loop;
   New_Line;
end Print_Bin_Arr;

function Int_To_Bin (Num : in INTEGER) return BINARY_ARRAY is
   Arr : BINARY_ARRAY;
   Temp_Num : INTEGER := Num;
begin
   for I in Arr'Range loop
      Arr(I) := Temp_Num mod 2;
      Temp_Num := Temp_Num / 2;
   end loop;
   Reverse_Bin_Arr(Arr);
   return Arr;
end Int_To_Bin;

function Bin_To_Int (Arr : in BINARY_ARRAY) return INTEGER is
   Num : INTEGER := 0;
   reversedArr : BINARY_ARRAY := Arr;
begin
Reverse_Bin_Arr(reversedArr);
   for I in reversedArr'Range loop
      Num := Num + reversedArr(I) * (2 ** (I - 1));
   end loop;
   return Num;
end Bin_To_Int;

function "+" (Left: in BINARY_ARRAY; Right : in BINARY_ARRAY) return BINARY_ARRAY is
   Result : BINARY_ARRAY;   
begin
   result := Int_To_Bin(Bin_To_Int(Left) + Bin_To_Int(right));
   return Result;
end "+";

function "+" (Left : in INTEGER; Right : in BINARY_ARRAY) return BINARY_ARRAY is
   Result : BINARY_ARRAY;
begin
   Result := Int_To_Bin(Left) + Right;
   return Result;
end "+";

function "-" (Left, Right : in BINARY_ARRAY) return BINARY_ARRAY is
   result : BINARY_ARRAY;
   begin
   result := Int_To_Bin(Bin_To_Int(Left) - Bin_To_Int(right));
   return result;
end "-";

function "-" (Left : in INTEGER; Right : in BINARY_ARRAY) return BINARY_ARRAY is
   Result : BINARY_ARRAY;
begin
   Result := Int_To_Bin(Left) - Right;
   return Result;
end "-";




end Assgn;
