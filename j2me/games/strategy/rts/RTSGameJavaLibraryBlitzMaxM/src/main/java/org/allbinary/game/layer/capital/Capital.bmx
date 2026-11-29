' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital
' juses

Type Capital Extends JObject
    Field value_Capital:Int
    

    Method jinit_Capital:Capital()
        Return Self
    End Method
    

    Method getTotalMoney:Int()
        Return Self.value_Capital
    End Method
    

    Method removeMoney(points:Int)
        Self.value_Capital :- points
    End Method
    

    Method addMoney(points:Int)
        Self.value_Capital :+ points
    End Method
End Type

Type Capital_S
    Global jinst:Capital_S

    Function jc:Capital_S()
        If jinst = Null Then
            jinst = New Capital_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

