' Generated Code Do Not Modify
' package org.allbinary.graphics.font
' juses Font StringMaker

Type FontDebugBase Extends JObject
    Field SET_FONT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FontDebugBase()
        Self.SET_FONT = "setFont"
    End Method

    Method jinit_FontDebugBase:FontDebugBase()
        Self.jfields_FontDebugBase()
        Return Self
    End Method
    

    Method debugMetrics(currentFont:Font, convertedTextSize:Float, displayMetrics:Object, stringBuffer:StringMaker)
    End Method
    

    Method debugDpi(densityDpi:Int, stringBuffer:StringMaker)
    End Method
    

    Method debugDimension(currentFont:Font, convertedTextSize:Float, longestDimensionTotalPixels:Int, stringBuffer:StringMaker)
    End Method
End Type

Type FontDebugBase_S
    Global jinst:FontDebugBase_S
    Field instanceBase:FontDebugBase

    Function jc:FontDebugBase_S()
        If jinst = Null Then
            jinst = New FontDebugBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceBase = New FontDebugBase.jinit_FontDebugBase()
    End Method
    

    Function getInstance:FontDebugBase()
        Return FontDebugBase_S.jc().instanceBase
    End Function
End Type

