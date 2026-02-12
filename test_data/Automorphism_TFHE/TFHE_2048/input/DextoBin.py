
f1=open('Bin_Poly.txt','w',encoding='utf-8')
f2=open('input_PolynomialMulByXai.txt','r',encoding='utf-8')
date = f2.readlines()

len_date =len(date)
print(len_date)
for i in range(len_date):
    date[i]=date[i].rstrip()
    f1.write(bin(int(date[i]))[2:]+'\n')
    print(int(date[i]))
f1.close()
f2.close()