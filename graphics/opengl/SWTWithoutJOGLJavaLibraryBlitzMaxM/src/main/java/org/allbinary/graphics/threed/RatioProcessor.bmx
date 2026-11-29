' Generated Code Do Not Modify
' package org.allbinary.graphics.threed
' juses

Type RatioProcessor Extends JObject

    Method jinit_RatioProcessor:RatioProcessor()
        Return Self
    End Method
    

    Method setCustom(width:Int, height:Int, ratio:Float)
    End Method
End Type

Type RatioProcessor_S
    Global jinst:RatioProcessor_S

    Function jc:RatioProcessor_S()
        If jinst = Null Then
            jinst = New RatioProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

