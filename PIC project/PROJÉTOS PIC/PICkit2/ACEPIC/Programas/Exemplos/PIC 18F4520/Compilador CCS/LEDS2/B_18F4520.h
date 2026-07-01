#byte TRISD = 0xF95

struct {
   int RD0:1;
   int RD1:1;
   int RD2:1;
   int RD3:1;
   int RD4:1;
   int RD5:1;
   int RD6:1;
   int RD7:1;
} PORTD;

#locate PORTD = 0xF83
