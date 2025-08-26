## How to use this Perl script?

**Step1:**  
Prepare your test data, which must be a .csv file.
It should be displayed as shown in the following example:

```
Test#,Test_Name,Unit,Low_Limit,High_Limit,1,2,3  
1,CNT:TEST_3_POS,V,0.3,0.9,0.743135,0.743135,0.743135    
2,CNT:TEST_4_POS,V,0.3,0.9,0.730312,0.930426,0.730484  
3,CNT:TEST_5_POS,V,0.3,0.9,0.699939,0.699825,0.299882   
```
If you open it in Excel, it should look like this:

| Test# | Test_Name     | Unit | Low_Limit | High_Limit | 1        | 2        | 3        |
|-------|---------------|------|-----------|------------|----------|----------|----------|
| 1     | CNT:TEST_3_POS | V    | 0.3       | 0.9        | 0.743135 | 0.743135 | 0.743135 |
| 2     | CNT:TEST_4_POS | V    | 0.3       | 0.9        | 0.730312 | 0.930426 | 0.730484 |
| 3     | CNT:TEST_5_POS | V    | 0.3       | 0.9        | 0.699939 | 0.699825 | 0.299882 |

**Step2:**    
In the same folder, open the Windows PowerShell (shitf + right click and select "Open PowerShell window here")

**Step3:**  
Enter the following command in the PowerShell window  
``` Perl highlight_failures.pl test_data_example.CSV ```  

Failed values will be highlighted in the output file `test_data_example.xlsx`.

