' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses Exception

Type TestRemoteHighScoresNotFinished Extends JObject
    

    Method jinit_TestRemoteHighScoresNotFinished:TestRemoteHighScoresNotFinished()
        Return Self
    End Method
End Type

Type TestRemoteHighScoresNotFinished_S
    Global jinst:TestRemoteHighScoresNotFinished_S
    Field PATH:String

    Function jc:TestRemoteHighScoresNotFinished_S()
        If jinst = Null Then
            jinst = New TestRemoteHighScoresNotFinished_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PATH = "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"
    End Method
    

    Function main(args:String[])
        New TestRemoteHighScoresNotFinished.jinit_TestRemoteHighScoresNotFinished()
    End Function
End Type

