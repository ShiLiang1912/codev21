/*
// forTFHE N=1024 

`define DW 30     // data_width
`define M  30'd1073707009   // modulus
`define u  31'd1073776640  // barret_modular_mul 棰勮绠楀??  u=2^(2*DW)/M   q = [([Z/2^(k-1)] * u)/2^(k+1)]
//yuangen    23

`define N_inv 30'd1072658467


`define SUB_DW 30      // 下一级的位宽 ，功能仿真的时候用这个
`define SUB_DW2 60
`define SUB_M  30'd1073707009   // modulus
`define SUB_u  31'd1073776640   // 预计算值 
`define sub_modular_half 536853505  // (M+1)/2

//随便给的一个值
`define  modular_half 536853505 

`define SUB_M1_H  30'd1073707009   
`define SUB_u1_H  31'd1073776640 
`define SUB_M1_L  30'd1073707009 
`define SUB_u1_L  31'd1073776640


`define M_half_L  15'b111100000000001  
`define M_half_H  15'b111111111111110 

`define u_half_L  16'b1000100000000000    
`define u_half_H  16'b0100000000000000  


///////NTT
`define tw8_0    30'd1
`define tw8_1    30'd237983741
`define tw8_2    30'd756654039
`define tw8_3    30'd386577268



`define tw16_0     30'd1
`define tw16_1     30'd790395049
`define tw16_2     30'd237983741
`define tw16_3     30'd892179395
`define tw16_4     30'd756654039         
`define tw16_5     30'd159317188  
`define tw16_6     30'd386577268
`define tw16_7     30'd669101985


`define tw32_0    30'd1
`define tw32_1    30'd1012022445
`define tw32_2    30'd790395049
`define tw32_3    30'd559119767
`define tw32_4    30'd237983741
`define tw32_5    30'd781291768
`define tw32_6    30'd892179395
`define tw32_7    30'd763352303
`define tw32_8    30'd756654039
`define tw32_9    30'd614675591
`define tw32_10   30'd159317188
`define tw32_11   30'd274298051
`define tw32_12   30'd386577268
`define tw32_13   30'd289581939
`define tw32_14   30'd669101985
`define tw32_15   30'd998490190


`define tw64_0   30'd1
`define tw64_1   30'd1012883879
`define tw64_2   30'd1012022445
`define tw64_3   30'd295858674
`define tw64_4   30'd790395049
`define tw64_5   30'd681021836
`define tw64_6   30'd559119767
`define tw64_7   30'd451545390
`define tw64_8   30'd237983741
`define tw64_9   30'd893179956
`define tw64_10  30'd781291768
`define tw64_11  30'd420603237
`define tw64_12  30'd892179395
`define tw64_13  30'd319797578
`define tw64_14  30'd763352303
`define tw64_15  30'd484965608
`define tw64_16  30'd756654039
`define tw64_17  30'd332102950
`define tw64_18  30'd614675591
`define tw64_19  30'd779765305
`define tw64_20  30'd159317188
`define tw64_21  30'd286935263
`define tw64_22  30'd274298051
`define tw64_23  30'd426078781
`define tw64_24  30'd386577268
`define tw64_25  30'd863022901
`define tw64_26  30'd289581939
`define tw64_27  30'd974034532
`define tw64_28  30'd669101985
`define tw64_29  30'd801265300
`define tw64_30  30'd998490190
`define tw64_31  30'd671613676



/////INTT

`define tw8_f_0    30'd1        
`define tw8_f_1    30'd687129741
`define tw8_f_2    30'd317052970
`define tw8_f_3    30'd835723268



`define tw16_f_0     30'd1        
`define tw16_f_1     30'd404605024
`define tw16_f_2     30'd687129741
`define tw16_f_3     30'd914389821
`define tw16_f_4     30'd317052970         
`define tw16_f_5     30'd181527614  
`define tw16_f_6     30'd835723268
`define tw16_f_7     30'd283311960


`define tw32_f_0    30'd1          
`define tw32_f_1    30'd75216819
`define tw32_f_2    30'd404605024          
`define tw32_f_3    30'd784125070          
`define tw32_f_4    30'd687129741          
`define tw32_f_5    30'd799408958          
`define tw32_f_6    30'd914389821          
`define tw32_f_7    30'd459031418          
`define tw32_f_8    30'd317052970          
`define tw32_f_9    30'd310354706          
`define tw32_f_10   30'd181527614          
`define tw32_f_11   30'd292415241          
`define tw32_f_12   30'd835723268          
`define tw32_f_13   30'd514587242          
`define tw32_f_14   30'd283311960          
`define tw32_f_15   30'd61684564          


`define tw64_f_0   30'd1                              
`define tw64_f_1   30'd402093333                      
`define tw64_f_2   30'd75216819                       
`define tw64_f_3   30'd272441709                      
`define tw64_f_4   30'd404605024                      
`define tw64_f_5   30'd99672477                       
`define tw64_f_6   30'd784125070                      
`define tw64_f_7   30'd210684108                      
`define tw64_f_8   30'd687129741                      
`define tw64_f_9   30'd647628228                      
`define tw64_f_10   30'd799408958                     
`define tw64_f_11   30'd786771746                     
`define tw64_f_12   30'd914389821                     
`define tw64_f_13   30'd293941704                     
`define tw64_f_14   30'd459031418                     
`define tw64_f_15   30'd741604059                     
`define tw64_f_16   30'd317052970                     
`define tw64_f_17   30'd588741401                     
`define tw64_f_18   30'd310354706                     
`define tw64_f_19   30'd753909431                     
`define tw64_f_20   30'd181527614                     
`define tw64_f_21   30'd653103772                     
`define tw64_f_22   30'd292415241                     
`define tw64_f_23   30'd180527053                     
`define tw64_f_24   30'd835723268                     
`define tw64_f_25   30'd622161619                     
`define tw64_f_26   30'd514587242                     
`define tw64_f_27   30'd392685173                     
`define tw64_f_28   30'd283311960                     
`define tw64_f_29   30'd777848335                     
`define tw64_f_30   30'd61684564                      
`define tw64_f_31   30'd60823130                      

`define depth   64
`define depth_4 4  
`define depth_16 16 
`define depth_32 32  
`define depth_64 64 
`define depth_128 128
`define depth_256 256
`define depth_512 512
`define depth_1024 1024

*/


//////////*/
////for TFHE N=2048 NTT
///for CKKS N=65536 NTT
`define DW 36     // data_width
`define M  36'd68718428161   // modulus
`define u  37'd68720525327  // barret_modular_mul 棰勮绠楀??  u=2^(2*DW)/M   q = [([Z/2^(k-1)] * u)/2^(k+1)]
//ytuangeng     7


`define SUB_DW 30      // 下一级的位宽 ，功能仿真的时候用这个
`define SUB_DW2 60
`define SUB_M  30'd1073707009   // modulus
`define SUB_u  31'd1073776640   // 预计算值 
`define sub_modular_half 536853505  // (M+1)/2

//随便给的一个值
`define  modular_half 536853505 

`define SUB_M1_H  30'd1073707009   
`define SUB_u1_H  31'd1073776640 
`define SUB_M1_L  30'd1073707009 
`define SUB_u1_L  31'd1073776640


`define M_half_L  15'b111100000000001  
`define M_half_H  15'b111111111111110 

`define u_half_L  16'b1000100000000000    
`define u_half_H  16'b0100000000000000  


//////2048
//`define N_inv 36'd68684874241

///////65536
`define N_inv 36'd68717379601


///NTT
////twiddle factor
`define tw8_0    36'd1
`define tw8_1    36'd40649610307
`define tw8_2    36'd68548229351
`define tw8_3    36'd40515394115


`define tw16_0    36'd1
`define tw16_1    36'd53793352420
`define tw16_2    36'd40649610307
`define tw16_3    36'd22775080275
`define tw16_4    36'd68548229351
`define tw16_5    36'd39088022113
`define tw16_6    36'd40515394115
`define tw16_7    36'd6172223897


`define tw32_0    36'd1
`define tw32_1    36'd282868319
`define tw32_2    36'd53793352420
`define tw32_3    36'd33168001847
`define tw32_4    36'd40649610307
`define tw32_5    36'd24330746773
`define tw32_6    36'd22775080275
`define tw32_7    36'd18054391063
`define tw32_8    36'd68548229351
`define tw32_9    36'd4615383566
`define tw32_10   36'd39088022113
`define tw32_11   36'd39821761073
`define tw32_12   36'd40515394115
`define tw32_13   36'd4189086644
`define tw32_14   36'd6172223897
`define tw32_15   36'd36531334100


`define tw64_0   36'd1
`define tw64_1   36'd28900911566
`define tw64_2   36'd282868319
`define tw64_3   36'd8183097536
`define tw64_4   36'd53793352420
`define tw64_5   36'd22674973584
`define tw64_6   36'd33168001847
`define tw64_7   36'd15498156387
`define tw64_8   36'd40649610307
`define tw64_9   36'd34814650354
`define tw64_10  36'd24330746773
`define tw64_11  36'd28629511797
`define tw64_12  36'd22775080275
`define tw64_13  36'd53011416239
`define tw64_14  36'd18054391063
`define tw64_15  36'd26863057062
`define tw64_16  36'd68548229351
`define tw64_17  36'd64898587260
`define tw64_18  36'd4615383566
`define tw64_19  36'd28749061780
`define tw64_20  36'd39088022113
`define tw64_21  36'd67493651428
`define tw64_22  36'd39821761073
`define tw64_23  36'd16928763129
`define tw64_24  36'd40515394115
`define tw64_25  36'd18777214270
`define tw64_26  36'd4189086644
`define tw64_27  36'd4954263238
`define tw64_28  36'd6172223897
`define tw64_29  36'd3197315497
`define tw64_30  36'd36531334100
`define tw64_31  36'd15528357030


////INTT

////twiddle factor
`define tw8_f_0    36'd1
`define tw8_f_1    36'd28203034046
`define tw8_f_2    36'd170198810
`define tw8_f_3    36'd28068817854


`define tw16_f_0    36'd1
`define tw16_f_1    36'd62546204264
`define tw16_f_2    36'd28203034046
`define tw16_f_3    36'd29630406048
`define tw16_f_4    36'd170198810
`define tw16_f_5    36'd45943347886
`define tw16_f_6    36'd28068817854
`define tw16_f_7    36'd14925075741


`define tw32_f_0    36'd1
`define tw32_f_1    36'd32187094061
`define tw32_f_2    36'd62546204264
`define tw32_f_3    36'd64529341517
`define tw32_f_4    36'd28203034046
`define tw32_f_5    36'd28896667088
`define tw32_f_6    36'd29630406048
`define tw32_f_7    36'd64103044595
`define tw32_f_8    36'd170198810
`define tw32_f_9    36'd50664037098
`define tw32_f_10   36'd45943347886
`define tw32_f_11   36'd44387681388
`define tw32_f_12   36'd28068817854
`define tw32_f_13   36'd35550426314
`define tw32_f_14   36'd14925075741
`define tw32_f_15   36'd68435559842


`define tw64_f_0   36'd1
`define tw64_f_1   36'd53190071131
`define tw64_f_2   36'd32187094061
`define tw64_f_3   36'd65521112664
`define tw64_f_4   36'd62546204264
`define tw64_f_5   36'd63764164923
`define tw64_f_6   36'd64529341517
`define tw64_f_7   36'd49941213891
`define tw64_f_8   36'd28203034046
`define tw64_f_9   36'd51789665032
`define tw64_f_10  36'd28896667088
`define tw64_f_11  36'd1224776733
`define tw64_f_12  36'd29630406048
`define tw64_f_13  36'd39969366381
`define tw64_f_14  36'd64103044595
`define tw64_f_15  36'd3819840901
`define tw64_f_16  36'd170198810
`define tw64_f_17  36'd41855371099
`define tw64_f_18  36'd50664037098
`define tw64_f_19  36'd15707011922
`define tw64_f_20  36'd45943347886
`define tw64_f_21  36'd40088916364
`define tw64_f_22  36'd44387681388
`define tw64_f_23  36'd33903777807
`define tw64_f_24  36'd28068817854
`define tw64_f_25  36'd53220271774
`define tw64_f_26  36'd35550426314
`define tw64_f_27  36'd46043454577
`define tw64_f_28  36'd14925075741
`define tw64_f_29  36'd60535330625
`define tw64_f_30  36'd68435559842
`define tw64_f_31  36'd39817516595

`define depth   64
`define depth_4 4  
`define depth_16 16 
`define depth_32 32  
`define depth_64 64 
`define depth_128 128
`define depth_256 256
`define depth_512 512
`define depth_1024 1024



////////////*/


////for CKKS N=65536 NTT
//`define DW 45     // data_width
//`define M  45'd35184368025601   // modulus
//`define u  46'd35184376152063  // barret_modular_mul 棰勮绠楀??  u=2^(2*DW)/M   q = [([Z/2^(k-1)] * u)/2^(k+1)]
////ytuangeng 13

//`define N_inv 45'd35183831154751

/////////NTT
//////twiddle factor
//`define tw8_0    45'd1
//`define tw8_1    45'd9493575637742
//`define tw8_2    45'd23491276879005
//`define tw8_3    45'd2560786383206



//`define tw16_0    45'd1
//`define tw16_1    45'd34140019863643
//`define tw16_2    45'd9493575637742
//`define tw16_3    45'd15995313270390
//`define tw16_4    45'd23491276879005
//`define tw16_5    45'd25430941995740
//`define tw16_6    45'd2560786383206
//`define tw16_7    45'd13656628840991


//`define tw32_0   45'd1
//`define tw32_1   45'd21541575720614
//`define tw32_2   45'd34140019863643
//`define tw32_3   45'd286061631292
//`define tw32_4   45'd9493575637742
//`define tw32_5   45'd21334809293556
//`define tw32_6   45'd15995313270390
//`define tw32_7   45'd735024887976
//`define tw32_8   45'd23491276879005
//`define tw32_9   45'd4421028897443
//`define tw32_10  45'd25430941995740
//`define tw32_11  45'd7455491689674
//`define tw32_12  45'd2560786383206
//`define tw32_13  45'd15290634401901
//`define tw32_14  45'd13656628840991
//`define tw32_15  45'd22647557697526


//`define tw64_0   45'd1
//`define tw64_1   45'd33796189359747
//`define tw64_2   45'd21541575720614
//`define tw64_3   45'd9991196834136
//`define tw64_4   45'd34140019863643
//`define tw64_5   45'd18622805842501
//`define tw64_6   45'd286061631292
//`define tw64_7   45'd9784876321416
//`define tw64_8   45'd9493575637742
//`define tw64_9   45'd3789593428006
//`define tw64_10  45'd21334809293556
//`define tw64_11  45'd1198004431198
//`define tw64_12  45'd15995313270390
//`define tw64_13  45'd9595491916520
//`define tw64_14  45'd735024887976
//`define tw64_15  45'd32582080364035
//`define tw64_16  45'd23491276879005
//`define tw64_17  45'd16545988499509
//`define tw64_18  45'd4421028897443
//`define tw64_19  45'd17432990154563
//`define tw64_20  45'd25430941995740
//`define tw64_21  45'd16379859444951
//`define tw64_22  45'd7455491689674
//`define tw64_23  45'd15570177415708
//`define tw64_24  45'd2560786383206
//`define tw64_25  45'd18307880930967
//`define tw64_26  45'd15290634401901
//`define tw64_27  45'd27621385388042
//`define tw64_28  45'd13656628840991
//`define tw64_29  45'd28280335083686
//`define tw64_30  45'd22647557697526
//`define tw64_31  45'd2054081213847



////////INTT
//////twiddle factor
//`define tw8_f_0    45'd1
//`define tw8_f_1    45'd32623581642395
//`define tw8_f_2    45'd11693091146596
//`define tw8_f_3    45'd25690792387859


//`define tw16_f_0    45'd1
//`define tw16_f_1    45'd21527739184610
//`define tw16_f_2    45'd32623581642395
//`define tw16_f_3    45'd9753426029861
//`define tw16_f_4    45'd11693091146596
//`define tw16_f_5    45'd19189054755211
//`define tw16_f_6    45'd25690792387859
//`define tw16_f_7    45'd1044348161958


//`define tw32_f_0   45'd1
//`define tw32_f_1   45'd12536810328075
//`define tw32_f_2   45'd21527739184610
//`define tw32_f_3   45'd19893733623700
//`define tw32_f_4   45'd32623581642395
//`define tw32_f_5   45'd27728876335927
//`define tw32_f_6   45'd9753426029861
//`define tw32_f_7   45'd30763339128158
//`define tw32_f_8   45'd11693091146596
//`define tw32_f_9   45'd34449343137625
//`define tw32_f_10  45'd19189054755211
//`define tw32_f_11  45'd13849558732045
//`define tw32_f_12  45'd25690792387859
//`define tw32_f_13  45'd34898306394309
//`define tw32_f_14  45'd1044348161958
//`define tw32_f_15  45'd13642792304987


//`define tw64_f_0   45'd1
//`define tw64_f_1   45'd33130286811754
//`define tw64_f_2   45'd12536810328075
//`define tw64_f_3   45'd6904032941915
//`define tw64_f_4   45'd21527739184610
//`define tw64_f_5   45'd7562982637559
//`define tw64_f_6   45'd19893733623700
//`define tw64_f_7   45'd16876487094634
//`define tw64_f_8   45'd32623581642395
//`define tw64_f_9   45'd19614190609893
//`define tw64_f_10  45'd27728876335927
//`define tw64_f_11  45'd18804508580650
//`define tw64_f_12  45'd9753426029861
//`define tw64_f_13  45'd17751377871038
//`define tw64_f_14  45'd30763339128158
//`define tw64_f_15  45'd18638379526092
//`define tw64_f_16  45'd11693091146596
//`define tw64_f_17  45'd2602287661566
//`define tw64_f_18  45'd34449343137625
//`define tw64_f_19  45'd25588876109081
//`define tw64_f_20  45'd19189054755211
//`define tw64_f_21  45'd33986363594403
//`define tw64_f_22  45'd13849558732045
//`define tw64_f_23  45'd31394774597595
//`define tw64_f_24  45'd25690792387859
//`define tw64_f_25  45'd25399491704185
//`define tw64_f_26  45'd34898306394309
//`define tw64_f_27  45'd16561562183100
//`define tw64_f_28  45'd1044348161958
//`define tw64_f_29  45'd25193171191465
//`define tw64_f_30  45'd13642792304987
//`define tw64_f_31  45'd1388178665854





//`define depth   64
//`define depth_4 4  
//`define depth_16 16 
//`define depth_32 32  
//`define depth_64 64 
//`define depth_128 128
//`define depth_256 256
//`define depth_512 512
//`define depth_1024 1024