' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresHelperBase CircularIndexUtil NullHighScoresSingletonFactory HighScores

Type HighScoresHelper2 Extends HighScoresHelperBase
    Field circularIndexUtil_HighScoresHelper2_t:CircularIndexUtil
    Field selectedHighScores_HighScoresHelper2:HighScores

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresHelper2()
        Self.circularIndexUtil_HighScoresHelper2_t = CircularIndexUtil_S.createInstanceAt(0, 0)
        Self.selectedHighScores_HighScoresHelper2 = NullHighScoresSingletonFactory_S.getInstance()
    End Method

    Method jinit_HighScoresHelper2:HighScoresHelper2()
        Self.jinit_HighScoresHelperBase()
        Self.jfields_HighScoresHelper2()
        Return Self
    End Method
    

    Method setSelectedHighScores(selectedHighScores:HighScores)
        Self.selectedHighScores_HighScoresHelper2 = selectedHighScores
    End Method
    

    Method getSelectedHighScores:HighScores()
        Return Self.selectedHighScores_HighScoresHelper2
    End Method
    

    Method setHighScoresArray(highScoresArrayP:HighScores[])
        Super.setHighScoresArray(highScoresArrayP)
        Self.circularIndexUtil_HighScoresHelper2_t.setSize(Self.highScoresArrayP.Length)
        Self.selectHighScores()
    End Method
    

    Method selectHighScores()
        If Self.highScoresArrayP.Length = 0 Then
            Self.setSelectedHighScores(NullHighScoresSingletonFactory_S.getInstance())
            Return
        End If
        Self.circularIndexUtil_HighScoresHelper2_t.next_()
        Local highScores_l:HighScores = HighScores(JR.agetO(Self.highScoresArrayP, Self.circularIndexUtil_HighScoresHelper2_t.getIndex()))
        Local index:Int = 0
        #jl1
        While (highScores_l.getTotal() < 1) And (index < Self.highScoresArrayP.Length)
            highScores_l = HighScores(JR.agetO(Self.highScoresArrayP, Self.circularIndexUtil_HighScoresHelper2_t.next_()))
            index :+ 1
        Wend
        Self.setSelectedHighScores(highScores_l)
    End Method
End Type

Type HighScoresHelper2_S
    Global jinst:HighScoresHelper2_S

    Function jc:HighScoresHelper2_S()
        If jinst = Null Then
            jinst = New HighScoresHelper2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

