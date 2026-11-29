' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.score
' juses Scoreable ScoreHudWidget

Type ScoreableAddOnlyForHud Extends Scoreable
    Field scoreHudWidget_ScoreableAddOnlyForHud_t:ScoreHudWidget
    

    Method jinit_ScoreableAddOnlyForHud:ScoreableAddOnlyForHud(scoreVectorGraphic:ScoreHudWidget)
        Self.jinit_Scoreable(0)
        Self.scoreHudWidget_ScoreableAddOnlyForHud_t = scoreVectorGraphic
        Self.getScoreHudWidget().set(0)
        Return Self
    End Method
    

    Method removePoints(points:Int)
    End Method
    

    Method addPoints(points:Int)
        Super.addPoints(points)
        Self.getScoreHudWidget().add(points)
    End Method
    

    Method getScoreHudWidget:ScoreHudWidget()
        Return Self.scoreHudWidget_ScoreableAddOnlyForHud_t
    End Method
End Type

Type ScoreableAddOnlyForHud_S
    Global jinst:ScoreableAddOnlyForHud_S

    Function jc:ScoreableAddOnlyForHud_S()
        If jinst = Null Then
            jinst = New ScoreableAddOnlyForHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

