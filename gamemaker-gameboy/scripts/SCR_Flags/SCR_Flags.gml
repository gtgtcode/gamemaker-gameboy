function Flags() constructor {
    zero = false;
    subtract = false;
    half_carry = false;
    carry = false;

    self.to_byte = function() {
        return (zero       ? 1 : 0) << 7
             | (subtract   ? 1 : 0) << 6
             | (half_carry ? 1 : 0) << 5
             | (carry      ? 1 : 0) << 4;
    }

    self.from_byte = function(value) {
        zero       = ((value >> 7) & 1) == 1;
        subtract   = ((value >> 6) & 1) == 1;
        half_carry = ((value >> 5) & 1) == 1;
        carry      = ((value >> 4) & 1) == 1;
    }
}