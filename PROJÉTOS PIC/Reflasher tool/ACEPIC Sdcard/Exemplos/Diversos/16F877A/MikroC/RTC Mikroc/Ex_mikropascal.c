/*          procedure ds1307_init;
var seconds : byte;
begin
   seconds:=0;
   Soft_i2c_Config(portc, 4, 3); //usually
   Soft_i2c_start;
   Soft_i2c_write($D0);      // WR to RTC
   Soft_i2c_write($00);      // REG 0
   Soft_i2c_start();
   Soft_i2c_write($D1);      // RD from RTC
   seconds:=Bcd2Dec(Soft_i2c_read(0)); // Read current "seconds" in DS1307
   Soft_i2c_stop();
   seconds:=seconds and $7F;

   delay_us(3);

   Soft_i2c_start();
   Soft_i2c_write($D0);      // WR to RTC
   Soft_i2c_write($00);      // REG 0
   Soft_i2c_write(dec2bcd(seconds));     // Start oscillator with current "seconds value
   Soft_i2c_start();
   Soft_i2c_write($D0);      // WR to RTC
   Soft_i2c_write($07);      // Control Register
   Soft_i2c_write($80);      // Disable squarewave output pin
   Soft_i2c_stop();

end;

//**************************************
procedure ds1307_set_date_time(day, mth, year, dow, hr, min, sec : byte);
begin
  sec:=sec and $7F;
  hr:=hr and $3F;

  Soft_i2c_start();
  Soft_i2c_write($D0);               // I2C write address
  Soft_i2c_write($00);               // Start at REG 0 - Seconds
  Soft_i2c_write(Dec2Bcd(sec));       // REG 0
  Soft_i2c_write(Dec2Bcd(min));       // REG 1
  Soft_i2c_write(Dec2Bcd(hr));        // REG 2
  Soft_i2c_write(Dec2Bcd(dow));       // REG 3
  Soft_i2c_write(Dec2Bcd(day));       // REG 4
  Soft_i2c_write(Dec2Bcd(mth));       // REG 5
  Soft_i2c_write(Dec2Bcd(year));      // REG 6
  Soft_i2c_write($80);               // REG 7 - Disable squarewave output pin
  Soft_i2c_stop();
end;

//**************************************
procedure ds1307_get_date(var day, mth, year, dow : byte);
begin
  Soft_i2c_start();
  Soft_i2c_write($D0);
  Soft_i2c_write($03);                     // Start at REG 3 - Day of week
  Soft_i2c_start();
  Soft_i2c_write($D1);
  dow:=Bcd2Dec(Soft_i2c_read(1) and $7f);   // REG 3
  day:=Bcd2Dec(Soft_i2c_read(1) and $3f);   // REG 4
  mth:=Bcd2Dec(Soft_i2c_read(1) and $1f);   // REG 5
  year:=Bcd2Dec(Soft_i2c_read(0));         // REG 6}
  Soft_i2c_stop();
end;

//**************************************
procedure ds1307_get_time(var hr, min, sec : byte);
begin
  Soft_i2c_start();
  Soft_i2c_write($D0);
  Soft_i2c_write($00);            // Start at REG 0 - Seconds
  Soft_i2c_start();
  Soft_i2c_write($D1);
  sec:=Bcd2Dec(Soft_i2c_read(1) and $7f);
  min:=Bcd2Dec(Soft_i2c_read(1) and $7f);
  hr :=Bcd2Dec(Soft_i2c_read(0) and $3f);
  Soft_i2c_stop();
end;       */