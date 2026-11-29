' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.score
' juses NumberStringHud BasicColorFactory Exception BasicColor Font Graphics

Type ScoreHudWidget Extends NumberStringHud
    

    Method jinit_ScoreHudWidget:ScoreHudWidget(maxscore:Int, location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jinit_NumberStringHud("Pts ", maxscore, location, direction, bufferZone, basicColor_l)
        Self.updateMaxHeight = 14
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.updateMaxWidth = font_l.getSize() * 5
        Super.updateMeasurement(graphics_l)
    End Method
End Type

Type ScoreHudWidget_S
    Global jinst:ScoreHudWidget_S

    Function jc:ScoreHudWidget_S()
        If jinst = Null Then
            jinst = New ScoreHudWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ScoreHudWidget(maxscore:Int, location:Int, direction:Int)
        Return New ScoreHudWidget.jinit_ScoreHudWidget(maxscore, location, direction, 2, BasicColorFactory_S.getInstance().GREY)
    End Function
End Type

