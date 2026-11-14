void kentry(void){
  *((unsigned char*)0xb8000) = 'B';
  *((unsigned char*)0xb8001) = 0x0f;
}
