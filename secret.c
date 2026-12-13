#include <stdio.h>


int main(){
    int pin ;
    printf("Enter Pin : ");
    scanf("%d" , &pin);

    if(pin == 432234341){
        printf("Access Granted! \n");
    }
    else{
        printf("Wrong Pin! \n");
    }
}