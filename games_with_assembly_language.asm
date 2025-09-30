;HOW DID WE GENERATE RANDOM NUMBERS?
; generate random number between 1 and 6 in dl
;mov ah,0
;int 1AH ;picks the clock number in dx
;mov ax , dx
;mov dx,0
;mov bx,6
;div bx
;add dl , 1
.MODEL SMALL
.STACK 100H
.DATA
aa db 'WELCOME TO CSE341 PROJECT$'
a db 'Press 1 to toss a coin$'
b db 'press 3 to play rock, paper, scissor$'
bb db 'Press 4 to play dice roll game$'
bc db 'Press 2 to play Hand Cricket game$'
c db 'Enter your pick -------->>> $'
d dw '*****WELCOME TO COIN TOSS. BEST OF LUCK*****$ '
e db 'Press 1 to choose head$'
f db 'Press 2 to choose tail$'
g db 'Please try again with carefully$'
h db ?
i db ?
ii db ?
j db 'YOU PICKED HEAD$'
k db 'YOU PICKED TAIL$'
l db 'THE COIN GIVES HEAD$'
m db 'THE COIN GIVES TAIL$'
o db 'CONGRATULATIONS: YOU WON THE TOSS$'
p db 'OUCH! YOU LOST THE TOSS$'
q db 'DO YOU WANT TO TOSS AGAIN? 1--> YES || 2--> NO ---> $'
qq db 'DO YOU WANT TO PLAY AGAIN? 1--> YES || 2--> NO ---> $'
r db '*****THANK YOU FOR PLAYING*****$'
s db '*****WELCOME TO ROCK,PAPER SCISSORS. BEST OF LUCK*****$ '
t db 'Enter how many rounds you want to play: $'
u db ?
v db 'ROUND NO: $'
pa db 'YOUR POINT--> $'
ca db 'COMPUTERs POINT--> $'
ppoint db 0
cpoint db 0
arrow db '-->$'
space db ' $'
space2 db ' ||||| $'
w db 'Press 1 to play ROCK$'
x db 'Press 2 to play PAPER$'
y db 'Press 3 to play SCISSOR$'
wa db 'YOU PICKED ROCK$'
xa db 'YOU PICKED PAPER$'
ya db 'YOU PICKED SCISSOR$'
wb db 'COMPUTER PICKED ROCK$'
xb db 'COMPUTER PICKED PAPER$'
yb db 'COMPUTER PICKED SCISSOR$'
congov db '*****CONGRATULATIONS: YOU WON THIS ROUND*****$'
opsv db '*****OPSSS YOU LOST THIS ROUND*****$'
drawv db '*****THE ROUND IS DRAW*****$'
count dw ?
jitsov db 'WELL PLAYED CHAMP. YOU WON! FINAL SCORE: $'
harsov db 'BETTER LUCK NEXT TIME. YOU LOST! FINAL SCORE: $'
drawkorsov db 'WHAT A THRILLING MATCH! THE GAME IS DRAW! FINAL SCORE: $'
wc db '*****WELCOME TO DICE ROLLING GAME. BEST OF LUCK*****$ '
rules db 'Game rules: for each round players will roll a dice.$'
rules2 db 'After all rounds, Player with more point wins.$'
rules3 db 'Player can dice again if he hits a SIX$'
p1a db 'Player1 POINT: $'
p2a db 'Player2 POINT: $'
p1point db 0
p2point db 0
p1b db 'Player1 turn: Press any key to roll: $'
p2b db 'Player2 turn: Press any key to roll: $'
p1c db 'Player1 hits a ---> $'
p2c db 'Player2 hits a ---> $'
six db '***********Congrats! You hit a six. You can roll again*************$'
line db '--------------------------------------------------------------$'
line2 db '||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||$'
finals db 'Final Score: $'
p1w db 'Player1 wins.$'
p2w db 'Player2 wins.$'
p1d db 'The game is draw$'
crw db '*****WLECOME TO HAND CRICKET*****$'
rul db 'GAME RULES: After toss, Batsman and Bowler will pick 1-6$'
rul2 db 'If the number doesnt match, scoreboard will updated$'
rul3 db 'Else Batsman will be given OUTTT$'
tos db 'Press any key to toss---> $'
tempp db 0
batorball db 'Press 1 to BAT ||| Press 2 to BALL----> $'
ybat db 'YOU CHOSE TO BAT! BEST OF LUCK$'
yball db 'YOU CHOSE TO BALL! BEST OF LUCK$'
cbat db 'COMPUTER CHOSE TO BAT! BEST OF LUCK$'
cball db 'COMPUTER CHOSE TO BAll! BEST OF LUCK$'
myscore db 0
cscore db 0
playa db 'Play: $'
runa db 'RUN: $'
csay db 'Computer says: $'
ybtarget db 0
targ db 'TARGET: $'
outa db 'OUTTTTT$'
nowcom db 'Now, computer will bat$'
nowyou db 'Now, you will bat$'
win56 db 'YOU WON THE MATCH$'
lose56 db 'YOU LOST THE MATCH$'
draw56 db 'THE MATCH IS DRAW'
tfinish db '||| TARGET FINISHED$'
tnfinish db '||| TARGET NOT FINISHED$'
games1 DB
32,32,32,32,32,03,03,03,03,32,32,32,03,03,32,32,32,03,32,32,03,32,32,03,03,03,03,32,32,03,0
3,03,03,'$'
games2 DB
32,32,32,32,32,03,32,32,32,32,32,03,32,32,03,32,32,03,03,03,03,32,32,03,32,32,32,32,32,03,3
2,32,32,'$'
games3 DB
32,32,32,32,32,03,32,03,03,32,32,03,03,03,03,32,32,03,32,32,03,32,32,03,03,03,32,32,32,03,0
3,03,03,'$'
games4 DB
32,32,32,32,32,03,32,32,03,32,32,03,32,32,03,32,32,03,32,32,03,32,32,03,32,32,32,32,32,32,3
2,32,03,'$'
games5 DB
32,32,32,32,32,03,03,03,03,32,32,03,32,32,03,32,32,03,32,32,03,32,32,03,03,03,03,32,32,03,0
3,03,03,'$'
anykey db ' PRESS ANY KEY TO CONTINUE: $'
by db ' CREATED BY … $'
.CODE
MAIN PROC
MOV AX,@DATA
MOV DS,AX
PATTERN:
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
LEA DX, games1
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, games2
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, games3
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, games4
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, games5
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, by
MOV AH, 9
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
LEA DX, ANYKEY
MOV AH, 9
INT 21H
MOV AH,1
INT 21H
MOV AH,2
MOV DL,0AH
INT 21H
MOV AH,2
MOV DL,0DH
INT 21H
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,aa ;welc
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
lea dx,a ;toss coin string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
lea dx,bc ; cricket string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
lea dx,b ;rockpaper string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
lea dx,bb ;dice string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
enter1:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
lea dx,c ;enter pick
mov ah,9
int 21h
mov ah,1
int 21h
sub al,30h
cmp al,1 ;comparing
je coin
cmp al,2
je cricket
cmp al,3
je rps
cmp al,4
je dice
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp enter1
coin:
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,d
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,e ; head string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,f ;tail string show
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
enter2:
lea dx,c ;enter pick msg
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
mov h , al
CMP al,1
je youhead
cmp al,2
je youtail
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp enter2
youhead:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , j
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp random1
youtail:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , k
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
random1:
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,2
div bx
add dl , 1
mov i , dl
mov ch,h
mov cl, i
;done
CMP cl,1
je comhead
cmp cl,2
je comtail
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
comhead:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , l
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp berhobo
comtail:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , m
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
berhobo:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
cmp ch,cl
je won1
lea dx,p
mov ah,9
int 21h
mov ah,tempp ;cricket part
cmp ah,39
je tossl
jmp berhobo2
won1:
lea dx,o
mov ah,9
int 21h
mov ah,tempp ;cricket part
cmp ah,39
je tossw
berhobo2:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
playagain:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
lea dx,q ; do you want to play again?
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
cmp al,1
je coin
cmp al,2
je end
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
jmp playagain
;-----------------------------------------------------------------------------------
rps:
mov ppoint,0
mov cpoint,0
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,s ;welc
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,t ;enter how many rounds
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
mov u, al ;in u the num of rounds is saved
mov cl, u
mov ch,0
mov si,31h
rpsloop:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,pa ;printed your point
mov ah,9
int 21h
mov bl,ppoint
add bl,30h
mov ah,2
mov dl,bl
int 21h
lea dx,space2
mov ah,9
int 21h
lea dx,ca ;printed computer point
mov ah,9
int 21h
mov bl,cpoint
add bl,30h
mov ah,2
mov dl,bl
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,v ;printed round no
mov ah,9
int 21h
mov ah,2
mov dx,si
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, w ;pick rock
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, x ;pick paper
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, y ;pick scissor
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
enterpick:
lea dx, c ;enter your pick
mov ah,9
int 21h
mov ah,1
int 21h
sub al,30h
cmp al,1
je yourock
cmp al,2
je youpaper
cmp al,3
je youscissor
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;carefull messege
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp enterpick
yourock:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , wa ; you picekd rock
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp randomrock
youpaper:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , xa ; you picekd paper
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp randompaper
youscissor:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , ya ; you picekd scissor
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp randomscissor
randomrock:
mov count,cx
; generate random number between 1 and 3 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,3
div bx
add dl , 1
mov i , dl
mov cx,count
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
cmp i,1
je compicr
cmp i,2
je compicp
cmp i,3
je compics
compicr:
lea dx , wb ; comp picked rock
mov ah,9
int 21h
jmp draw
compicp:
lea dx , xb ; comp picked paper
mov ah,9
int 21h
jmp ops
compics:
lea dx , yb ; comp picked scissor
mov ah,9
int 21h
jmp congo
randompaper:
mov count,cx
; generate random number between 1 and 3 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,3
div bx
add dl , 1
mov i , dl
mov cx ,count
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
cmp i,1
je compicr1
cmp i,2
je compicp1
cmp i,3
je compics1
compicr1:
lea dx , wb ; comp picked rock
mov ah,9
int 21h
jmp congo
compicp1:
lea dx , xb ; comp picked paper
mov ah,9
int 21h
jmp draw
compics1:
lea dx , yb ; comp picked scissor
mov ah,9
int 21h
jmp ops
randomscissor:
mov count,cx
; generate random number between 1 and 3 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,3
div bx
add dl , 1
mov i , dl
mov cx,count
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
cmp i,1
je compicr2
cmp i,2
je compicp2
cmp i,3
je compics2
compicr2:
lea dx , wb ; comp picked rock
mov ah,9
int 21h
jmp ops
compicp2:
lea dx , xb ; comp picked paper
mov ah,9
int 21h
jmp congo
compics2:
lea dx , yb ; comp picked scissor
mov ah,9
int 21h
jmp draw
draw:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , drawv ; drawmsg
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp ber
congo:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , congov ; congomsg
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov bh,ppoint
inc bh
mov ppoint,bh
jmp ber
ops:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx , opsv ; opsmsg
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov bh,cpoint
inc bh
mov cpoint,bh
ber:
inc si
loop rpsloop
mov ah,ppoint
mov al,cpoint
cmp ah,al
jg jitso
je drawkorso
jl harso
jitso:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,jitsov
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,pa
mov ah,9
int 21h
mov ah,2
mov dl,ppoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,ca
mov ah,9
int 21h
mov ah,2
mov dl,cpoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp playagainss1
drawkorso:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,drawkorsov
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,pa
mov ah,9
int 21h
mov ah,2
mov dl,ppoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,ca
mov ah,9
int 21h
mov ah,2
mov dl,cpoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp playagainss1
harso:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,harsov
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,pa
mov ah,9
int 21h
mov ah,2
mov dl,ppoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,ca
mov ah,9
int 21h
mov ah,2
mov dl,cpoint
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
playagainss1:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,qq ; do you want to play again?
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
cmp al,1
je rps
cmp al,2
je end
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
jmp playagainss1
dice:
mov p1point,0
mov p2point,0
mov ah, 2 ; new line gap
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,wc
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,rules
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,rules2
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,rules3
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,t
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
mov u, al ;in u the num of rounds is saved
mov cl, u
mov ch,0
mov si,31h
diceloop:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,line
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,line2
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,v
mov ah,9
int 21h
mov ah,2
mov dx,si
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
p1:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,p1b
mov ah,9
int 21h
mov ah,1
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov count,cx
; generate random number between 1 and 3 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
add i,30h
mov cx,count
lea dx,p1c ;p1 hit a
mov ah,9
int 21h
mov ah,2
mov dl,i
int 21h
sub i,30h
mov ah,i
add p1point,ah
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,p1a ;printed p1 point
mov ah,9
int 21h
mov al,p1point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
lea dx,space2
mov ah,9
int 21h
lea dx,p2a ;printed p2 point
mov ah,9
int 21h
mov al,p2point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
cmp i,6
jg niche
jl niche
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,six ;printed six str
mov ah,9
int 21h
jmp p1
niche:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
lea dx,line
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
p2:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,p2b
mov ah,9
int 21h
mov ah,1
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov count,cx
; generate random number between 1 and 3 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
add i,30h
mov cx,count
lea dx,p2c ;p2 hit a
mov ah,9
int 21h
mov ah,2
mov dl,i
int 21h
sub i,30h
mov ah,i
add p2point,ah
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,p1a ;printed p1 point
mov ah,9
int 21h
mov al,p1point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
lea dx,space2
mov ah,9
int 21h
lea dx,p2a ;printed p2 point
mov ah,9
int 21h
mov al,p2point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
cmp i,6
jg niche2
jl niche2
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,six ;printed six str
mov ah,9
int 21h
jmp p2
niche2:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
lea dx,line2
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
add si,1
loop diceloop
Finalscore:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,finals
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,p1a ;printed p1 point
mov ah,9
int 21h
mov al,p1point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
lea dx,space2
mov ah,9
int 21h
lea dx,p2a ;printed p2 point
mov ah,9
int 21h
mov al,p2point
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov bh,p1point
mov bl,p2point
cmp bh,bl
jg p1win
jl p2win
je p1p2draw
p1win:
lea dx,p1w
mov ah,9
int 21h
jmp jao
p2win:
lea dx,p2w
mov ah,9
int 21h
jmp jao
p1p2draw:
lea dx,p1d
mov ah,9
int 21h
jao:
playagainss:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,qq ; do you want to play again?
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
cmp al,1
je dice
cmp al,2
je end
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
jmp playagainss
cricket:
mov cscore,0
mov myscore,0
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, crw ;welc messege
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, rul ;rule1 messege
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, rul2 ;rule2 messege
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, rul3 ;rule3 messege
mov ah,9
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, tos ;toss messege
mov ah,9
int 21h
mov ah,1
int 21h
mov tempp,39
jmp coin
tossw: ;you will choose
mov tempp,0
borb:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, batorball ;bat or ball
mov ah,9
int 21h
mov ah,1
int 21h
sub al,30h
cmp al,1
je ycbat
cmp al,2
je ycball
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp borb
ycbat:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, ybat ;you chose bat
mov ah,9
int 21h
jmp batfirst
ycball:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, yball ;you chose ball
mov ah,9
int 21h
jmp ballfirst
tossl: ;computer will choose
mov tempp,0
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,2
div bx
add dl , 1
mov i , dl
cmp dl,1
je ccbat
jmp ccball
ccbat:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, cbat ;com chose bat
mov ah,9
int 21h
jmp ballfirst
ccball:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, cball ;you chose bat
mov ah,9
int 21h
jmp batfirst
batfirst:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,myscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, playa ;play str
mov ah,9
int 21h
;--------------------------------------------------------------------sakib
jmp maincode
err:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,g
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
jmp maincode
maincode:
mov ah,1
int 21h
sub al,30h
mov bh,al
cmp al,1
jge cont
jmp err
cont:
cmp al,6
jle cont1
jmp err
cont1:
mov ii,bh
;---------------------------------------------------------------------sakib
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, csay ;computer says
mov ah,9
int 21h
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
mov ah,2
add dl, 30h
int 21h
mov bh,ii
mov bl,i
cmp bh,bl
je outt
jge runinc
runinc:
add myscore,bh
jmp batfirst
outt:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, outa ;outtt
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, targ ;target
mov ah,9
int 21h
mov al,myscore
add al,1
mov ybtarget,al
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, nowcom ;now com will bat
mov ah,9
int 21h
batfirst2:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,cscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, playa ;play str
mov ah,9
int 21h
;---------------------------------------------------sakib2
jmp maincode1
err1:
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
lea dx,g
mov ah,9
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
jmp maincode1
maincode1:
mov ah,1
int 21h
sub al,30h
mov bh,al
;
cmp al,1
jge cont2
jmp err1
cont2:
cmp al,6
jle cont3
jmp err1
cont3:
mov ii,bh
;---------------------------------------------------sakib2
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, csay ;computer says
mov ah,9
int 21h
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
mov ah,2
add dl, 30h
int 21h
mov bh,ii
mov bl,i
cmp bh,bl
je outt2
jge runinc2
runinc2:
add cscore,bl
mov bh,ybtarget
mov bl,cscore
cmp bl,bh
jge printrun
jmp printrun2
printrun:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,cscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
lea dx, tfinish ;target finished
mov ah,9
int 21h
jmp lose55
printrun2:
jmp batfirst2
outt2:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, outa ;outtt
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, tnfinish ;target not finished
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah,ybtarget
mov al,cscore
cmp ah,al
jg win55
jl lose55
je draw55
win55:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, win56 ;
mov ah,9
int 21h
jmp exit55
lose55:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, lose56 ;
mov ah,9
int 21h
jmp exit55
draw55:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, draw56 ;
mov ah,9
int 21h
exit55:
playagainss3:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,qq ; do you want to play again?
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
cmp al,1
je cricket
cmp al,2
je end
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
jmp playagainss3
;________________________________
ballfirst:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,cscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, playa ;play str
mov ah,9
int 21h
;mov ah,1
;int 21h
;sub al,30h
;mov ii,al
;---------------------------------------------------sakib2
jmp maincode2
err2:
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
lea dx,g
mov ah,9
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
jmp maincode2
maincode2:
mov ah,1
int 21h
sub al,30h
mov bh,al
;
cmp al,1
jge cont42
jmp err2
cont42:
cmp al,6
jle cont4
jmp err2
cont4:
mov ii,bh
;---------------------------------------------------sakib2
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, csay ;computer says
mov ah,9
int 21h
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
mov ah,2
add dl, 30h
int 21h
mov bh,ii
mov bl,i
cmp bh,bl
je outt3
jge runinc3
runinc3:
add cscore,bl
jmp ballfirst
outt3:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, outa ;outtt
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, targ ;target
mov ah,9
int 21h
mov al,cscore
add al,1
mov ybtarget,al
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, nowyou ;now you will bat
mov ah,9
int 21h
ballfirst2:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,myscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, playa ;play str
mov ah,9
int 21h
;mov ah,1
; int 21h
;sub al,30h
;mov ii,al
;---------------------------------------------------sakib2
jmp maincode55
err56:
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
lea dx,g
mov ah,9
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov ah,2
mov dl,0Ah
int 21h
mov dl,0Dh
int 21h
jmp maincode55
maincode55:
mov ah,1
int 21h
sub al,30h
mov bh,al
;
cmp al,1
jge cont9
jmp err56
cont9:
cmp al,6
jle cont0
jmp err56
cont0:
mov ii,bh
;---------------------------------------------------sakib2
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, csay ;computer says
mov ah,9
int 21h
; generate random number between 1 and 2 in dl
mov ah,0
int 1AH ;picks the clock ticking number in dx
mov ax , dx
mov dx,0
mov bx,6
div bx
add dl , 1
mov i , dl
mov ah,2
add dl, 30h
int 21h
mov bh,ii
mov bl,i
cmp bh,bl
je outt4
runinc4:
add myscore,bh
mov bh,ybtarget
mov bl,myscore
cmp bl,bh
jge printrun3
jmp printrun4
printrun3:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, runa ;run
mov ah,9
int 21h
mov al,myscore ;total run showed
mov ah,0
mov bh,10
div bh
mov bh,ah
mov bl,al
mov ah,2
mov dl,bl
add dl,30h
int 21h
mov ah,2
mov dl,bh
add dl,30h
int 21h
lea dx, tfinish ;target finished
mov ah,9
int 21h
jmp win57
printrun4:
jmp ballfirst2
outt4:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, outa ;outtt
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, tnfinish ;target not finished
mov ah,9
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
mov ah,ybtarget
mov al,myscore
cmp ah,al
jl win57
jg lose57
je draw57
win57:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, win56 ;
mov ah,9
int 21h
jmp exit57
lose57:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, lose56 ;
mov ah,9
int 21h
jmp exit57
draw57:
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, draw56 ;
mov ah,9
int 21h
exit57:
playagainss2:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,qq ; do you want to play again?
mov ah,9
int 21h
mov ah,1
int 21h
sub al, 30h
cmp al,1
je cricket
cmp al,2
je end
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx, g ;wrong input messege
mov ah,9
int 21h
jmp playagainss2
;------------------------------------------------------------------------------------------
end:
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line
mov dl , 0Ah
int 21h
mov ah, 2 ; new line and carige return
mov dl , 0Ah
int 21h
mov ah,2
mov dl, 0Dh
int 21h
lea dx,r ;thank you for playing
mov ah,9
int 21h
MAIN ENDP
END MAIN

