' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital
' juses Capital NumberStringHud

Type HudCapital Extends Capital
    Field capitalGraphic_HudCapital:NumberStringHud
    

    Method jinit_HudCapital:HudCapital(moneyGraphic:NumberStringHud)
        Self.jinit_Capital()
        Self.capitalGraphic_HudCapital = moneyGraphic
        Return Self
    End Method
    

    Method removeMoney(points:Int)
        Super.removeMoney(points)
        Self.capitalGraphic_HudCapital.reduce(points)
    End Method
    

    Method getTotalMoney:Int()
        Return Self.capitalGraphic_HudCapital.get()
    End Method
    

    Method addMoney(points:Int)
        Super.addMoney(points)
        Self.capitalGraphic_HudCapital.add(points)
    End Method
End Type

Type HudCapital_S
    Global jinst:HudCapital_S

    Function jc:HudCapital_S()
        If jinst = Null Then
            jinst = New HudCapital_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

