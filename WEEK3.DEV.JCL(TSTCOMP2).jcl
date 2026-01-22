//* RUN THIS 1ST AFTER MAKING COBOL FILE - CONFIRMED WORKING JCL   
//* THIS WILL COMPILE AND LINK EDIT PROGRAM2                       
//MTSTCOB2 JOB ,'TEST COBOL',CLASS=A,MSGCLASS=Q,MSGLEVEL=(1,1)     
//*             DONT ADD NOTIFY=&SYSUID, CHECK SPOOL               
//COB      EXEC PGM=IKFCBL00,REGION=4096K,                         
//            PARM='LOAD,SUPMAP,SIZE=2048K,BUF=1024K'              
//STEPLIB  DD DSN=SYS1.LINKLIB,DISP=SHR                            
//SYSPRINT DD SYSOUT=*                                             
//SYSUT1   DD UNIT=SYSDA,SPACE=(460,(700,100))                     
//SYSUT2   DD UNIT=SYSDA,SPACE=(460,(700,100))                     
//SYSUT3   DD UNIT=SYSDA,SPACE=(460,(700,100))                     
//SYSUT4   DD UNIT=SYSDA,SPACE=(460,(700,100))                     
//SYSIN    DD DSN=WEEK3.DEV.BCOB(PROGRAM2),DISP=SHR                
//SYSLIN   DD DSN=&LOADSET,DISP=(MOD,PASS),UNIT=SYSDA,             
//            SPACE=(80,(500,100))                                 
//*                                                                
//LKED     EXEC PGM=IEWL,                                          
//         PARM='LIST,XREF,LET',REGION=96K                         
//SYSLIN   DD DSN=&LOADSET,DISP=(OLD,DELETE)                       
//SYSLMOD  DD DSN=WEEK3.DEV.LOADLIB(PROGRAM2),DISP=SHR             
//SYSLIB   DD DSN=SYS1.COBLIB,DISP=SHR                             
//SYSUT1   DD UNIT=SYSDA,SPACE=(1024,(50,20))                      
//SYSPRINT DD SYSOUT=*                                             