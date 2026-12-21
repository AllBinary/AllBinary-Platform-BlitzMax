' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresHelperBase CircularIndexUtil HighScores

Type HighScoresHelper Extends HighScoresHelperBase
    Field circularIndexUtil_HighScoresHelper_t:CircularIndexUtil
    Field lastIndex:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresHelper()
        Self.circularIndexUtil_HighScoresHelper_t = CircularIndexUtil_S.createInstanceAt(0, 0)
        Self.lastIndex = -1
    End Method

    Method jinit_HighScoresHelper:HighScoresHelper()
        Self.jinit_HighScoresHelperBase()
        Self.jfields_HighScoresHelper()
        Return Self
    End Method
    

    Method setHighScoresArray(highScoresArrayP:HighScores[])
        Super.setHighScoresArray(highScoresArrayP)
        Self.circularIndexUtil_HighScoresHelper_t.setSize(Self.highScoresArrayP.Length)
    End Method
    

    Method getNextHighScores:HighScores()
        Local highScores_l:HighScores = HighScores(JR.agetO(Self.highScoresArrayP, Self.circularIndexUtil_HighScoresHelper_t.getIndex()))
        Local index:Int = 0
        #jl1
        While ((highScores_l.getTotal() < 1) Or (Self.lastIndex = Self.circularIndexUtil_HighScoresHelper_t.getIndex())) And (index < Self.highScoresArrayP.Length)
            Self.circularIndexUtil_HighScoresHelper_t.next_()
            highScores_l = HighScores(JR.agetO(Self.highScoresArrayP, Self.circularIndexUtil_HighScoresHelper_t.getIndex()))
            index :+ 1
        Wend
        Self.lastIndex = Self.circularIndexUtil_HighScoresHelper_t.getIndex()
        Return highScores_l
    End Method
    

    Method isAnyHighScores:Int()
        If Self.highScoresArrayP.Length < 1 Then
            Return False
        End If
        Local anyScores:Int = False
        Local highScores_l:HighScores
        If 1 Then
            Local index:Int = Self.highScoresArrayP.Length - 1
            #jl2
            While index >= 0
            highScores_l = Self.highScoresArrayP[index]
            If highScores_l.getTotal() > 0 Then
                anyScores = True
            End If
                index :- 1
            Wend
        End If
        Return anyScores
    End Method
End Type

Type HighScoresHelper_S
    Global jinst:HighScoresHelper_S

    Function jc:HighScoresHelper_S()
        If jinst = Null Then
            jinst = New HighScoresHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

