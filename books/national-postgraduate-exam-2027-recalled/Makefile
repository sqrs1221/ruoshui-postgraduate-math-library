# make        —— 编译完整版（含解答）
# make student—— 编译学生版（隐藏解答）
# make clean  —— 清理中间文件
all:
	latexmk -xelatex main.tex
student:
	latexmk -xelatex -jobname=main-nosolution -usepretex='\PassOptionsToClass{nosolution}{elegantexercise}' main.tex
clean:
	latexmk -C
	rm -f *.xdv *.synctex.gz *.run.xml *.bbl
