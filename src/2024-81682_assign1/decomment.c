#include <stdio.h>
#include <assert.h>
#include <stdlib.h>

/* This is skeleton code for reading characters from
standard input (e.g., a file or console input) one by one until
the end of the file (EOF) is reached. It keeps track of the current
line number and is designed to be extended with additional
functionality, such as processing or transforming the input data.
In this specific task, the goal is to implement logic that removes
C-style comments from the input. */

// Cuan Shaffrey, Assignment1, decomment.c

int main(void)
{
  // ich: int type variable to store character input from getchar() (abbreviation of int character)
  int ich;
  // line_cur & line_com: current line number and comment line number (abbreviation of current line and comment line)
  int line_cur, line_com;
  // ch: character that comes from casting (char) on ich (abbreviation of character)
  char ch;

  line_cur = 1;
  line_com = -1;

//Constant states that are assigned deppending on the character generated
  enum {  
    grand,                 
    slash,
    string,
    charachter,
    deleteLine,
    mulDeletLine,
    fileName
    };
  int state = grand;                               // state is initially set to grand
  int errorCheck;                                  // variable which indicates if an error has occured
  

  // This while loop reads all characters from standard input one by one
  while (1)
  {
    int got_eof = 0;                               // eof set to 0
    ich = getchar();                               // get the charachter
    if (ich == EOF)                                // if end of file leave while loop
    break;

    ch = (char)ich;                                // get the charachter

  // This switch statement changes the state depending on the charachter from the standard imput
    switch (state){             
      case grand:                                  // state is ok
      if(ch == '/'){                               
        state = slash;                             // if input is a slash (/), change state to slash
      }
      else if(ch == '"'){
        state = string;                            // if input is a quote ("), change state to string
        printf("%c", ch);                          // print the first quotation
      }
      else if (ch =='\''){
        state = charachter;                        // if input is an apostraphy ('), change state to character
        printf("%c", ch);                          // print the first apostraphy

      }
      else if(ch == '<'){
        state = fileName;                          // if input is a less then sign (<), change state to fileName
        printf("%c", ch);                          // print the first sign
      }
      else{
        printf("%c", ch);                          // print the first charachter

      }
      break;

      case slash:                                  // the state is a slash
      if(ch == '/'){
        ch = ' ';
        state = deleteLine;                        // if input is a slash (/), repelace the charachter with a slash and change the state to deleteLine
        printf("%c", ch);                          // print the space
      }
        else if(ch == '*'){
        ch = ' ';
        state = mulDeletLine;                      // if input is an astrix (*), replace the charachter with a space and change the state to delete multiple lines
        line_com = line_cur;                       // take note of the commented line in case of error
        errorCheck = 1;                            // set the error check to 1
        printf("%c", ch);                          // print the space
      }
      else{
        printf("%c", '/');                         // print the original slash
        state = grand;                             // change the state to grand
        printf("%c", ch);                          // print the current charachter

      }
      break;

      case deleteLine:                             // state is to delete the line
      while(ch != '\n'){                           // This while loop deletes every charachter untill a new line is indicated
        ch = (char)getchar();
      }
      printf("%c", ch);                            // print the new line
      state = grand;                               // change state to grand
      break;

      case mulDeletLine:                           // this states deletes multiple lines
        if (ch == '*'){                            // if next charachter is astrix (checking if the multiline deletion is stopped)
          while(ch == '*'){                        // This while loop is just used in case there is two astrixs in a row
          ch = (char)getchar();
          }
        if (ch == '/'){
          errorCheck = 0;                          // if a slash comes after an astrix the multiline deletion is stopped,
          state = grand;                           // the error check if set to 0, indicating no error and the state is set to grand
        }
      }
       if(ch == '\n'){
        printf("%c", ch);                          // print the new line
      }
        break;
      
        case (string):
        printf("%c", ch);                          // if the case is a string
        if(ch == '"'){
          state = grand;                           // if the closing quotes appear, set state to grand
        }
        break;

        case (charachter):
        printf("%c", ch);                          // if the case is charachter
        if(ch == '\''){
           state = grand;                          // if closing apostraphy appears, set state to grand
        }
        break;

        case (fileName):                           // if the case is set to file name
        while(ch != '>'){                          // this while loop prints all charchters until there is a greater then sign
        printf("%c", ch);
        ch = (char)getchar();
        if(ch == ' '){
          //error
        }
        }
        printf("%c", ch);                          
        state = grand;                             // print greater then sign and set state to grand
        break;
      
    }
    // TODO: Implement the decommenting logicC

    if (ch == '\n'){
      line_cur++;                                  // if new line, add 1 to the current line
    }
    if (got_eof)
      break;                                       // if the end of file, break
  }
  if(errorCheck ==1){                              // if multiline deletion wastnt clossed, error message will print and return is set to failure
    fprintf(stderr, "Error: line %d: unterminated comment\n", line_com);
    return (EXIT_FAILURE);
  }

  return (EXIT_SUCCESS);                           // else return success
}
