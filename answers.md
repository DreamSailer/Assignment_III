# Assignment III
## Command line tools and shell programming
### Question 1: Listing all separate chapters

**Command**

ls chapter[0-9][0-9].txt

**Output**

chapter01.txt  chapter03.txt  chapter05.txt  chapter07.txt  chapter09.txt  chapter11.txt
chapter02.txt  chapter04.txt  chapter06.txt  chapter08.txt  chapter10.txt  chapter12.txt

**comment**

The wildcard pattern [0-9][0-9] matches two consecutive digits used only in the names of the chapters.

### Question 2: Finding all mentions of Dinah across all chapters

**Command**
grep Dinah chapter[0-9][0-9].txt

**Output**
chapter01.txt:talking again. ‘Dinah’ll miss me very much to-night, I should think!’
chapter01.txt:(Dinah was the cat.) ‘I hope they’ll remember her saucer of milk at
chapter01.txt:tea-time. Dinah my dear! I wish you were down here with me! There are no
chapter01.txt:Dinah, and saying to her very earnestly, ‘Now, Dinah, tell me the truth:
chapter02.txt:about it. And yet I wish I could show you our cat Dinah: I think you’d
chapter03.txt:‘I wish I had our Dinah here, I know I do!’ said Alice aloud, addressing
chapter03.txt:‘And who is Dinah, if I might venture to ask the question?’ said the
chapter03.txt:‘Dinah’s our cat. And she’s such a capital one for catching mice you
chapter03.txt:‘I wish I hadn’t mentioned Dinah!’ she said to herself in a melancholy
chapter03.txt:cat in the world! Oh, my dear Dinah! I wonder if I shall ever see you
chapter04.txt:a rabbit! I suppose Dinah’ll be sending me on messages next!’ And she
chapter04.txt:think,’ Alice went on, ‘that they’d let Dinah stop in the house if it
chapter04.txt:out as loud as she could, ‘If you do. I’ll set Dinah at you!’

**Comment**
The grep command searches all chapters except for front- and backmatter for the name Dinah and finds and displays the matching lines in four chapters

**Additional command**
grep -c Dinah chapter[0-9][0-9].txt

**Ouput**
chapter01.txt:4
chapter02.txt:1
chapter03.txt:5
chapter04.txt:3
chapter05.txt:0
chapter06.txt:0
chapter07.txt:0
chapter08.txt:0
chapter09.txt:0
chapter10.txt:0
chapter11.txt:0
chapter12.txt:0

**Comment**
-c counts the number of lines containing Dinah in each chapter.

### Question 3: The number of occurrences of the word Alice in each of the chapters

**Command**
grep -c Alice chapter[0-9][0-9].txt

**Output**
chapter01.txt:28
chapter02.txt:24
chapter03.txt:23
chapter04.txt:31
chapter05.txt:35
chapter06.txt:43
chapter07.txt:51
chapter08.txt:38
chapter09.txt:51
chapter10.txt:30
chapter11.txt:16
chapter12.txt:23

**Comment**
The grep command with -c counts the number of lines containing Alice in each chapter

### Question 4: Writing a Bash script

***script***
[question4.sh](question4.sh)

**Command**
bash question4.sh

**Output**
chapter01.txt:28	   212 chapter01.txt
chapter02.txt:24	   201 chapter02.txt
chapter03.txt:23	   244 chapter03.txt
chapter04.txt:31	   261 chapter04.txt
chapter05.txt:35	   296 chapter05.txt
chapter06.txt:43	   317 chapter06.txt
chapter07.txt:51	   339 chapter07.txt
chapter08.txt:38	   303 chapter08.txt
chapter09.txt:51	   317 chapter09.txt
chapter10.txt:30	   299 chapter10.txt
chapter11.txt:16	   258 chapter11.txt
chapter12.txt:23	   283 chapter12.txt
**Comment**
The Bash script uses grep -c to count lines containing Alice and wc -l to count all lines in each chapter.
The head -n -1 command excludes the final line containing the total numbers of lines across all chapters.

### Question 5: The proportion of lines that mention Alice in each chapter

python script: [question5.py](question5.py)

**Command**
bash question4.sh | python3 question5.py

**output**
chapter01.txt 0.1320754716981132
chapter02.txt 0.11940298507462686
chapter03.txt 0.0942622950819672
chapter04.txt 0.11877394636015326
chapter05.txt 0.11824324324324324
chapter06.txt 0.13564668769716087
chapter07.txt 0.1504424778761062
chapter08.txt 0.1254125412541254
chapter09.txt 0.1608832807570978
chapter10.txt 0.10033444816053512
chapter11.txt 0.06201550387596899
chapter12.txt 0.0812720848056537

**comment**
The python script reads the output of question4 through sys.stdin, extracts the two counts, and computes the proportion through dividing the number lines containing Alice by the total number of lines in each chapter

### Question 6 List of types with token counts

**Command**

tr ' ' '\n' < tokenized.txt | sort | uniq -c 

**output**

    450 !
     51 (
     56 )
     60 *
   2418 ,
    264 --
    989 .
    233 :
    194 ;
    202 ?
      7 [
      2 ]
      4 _
    631 a
      1 a-piece
      1 abide
      1 able
     94 about
      3 above
      1 absence

**Comment**
The tr comand replaces spaces with newlines, placing each token on a separate line. The sort command groups identical tokens together, and uniq -c counts their frequencies. 

### Question 7: Numeric and reverse sorting

-n sorts the frequencies numerically. -r reverses the sorting order and plces the highest frequency first. In my environment, removing -n did not chaneg the first 20 results.  Removing -r resulted in ascending rather than descending order. 



































