' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Rectangle DisplayInfoSingleton PointFactory

Type CommonButtons Extends JObject
    Field STANDARD_BUTTON_SIZE:Int
    Field NORMAL_BUTTON:Rectangle
    Field LARGE_BUTTON:Rectangle
    

    Method jinit_CommonButtons:CommonButtons()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local commonButtonSize:Int = 128
        #jl1
        While commonButtonSize > 64
            Local totalColumns:Int = displayInfo.getLastWidth() / JR.nzI(commonButtonSize)
            Local totalRows:Int = displayInfo.getLastHeight() / JR.nzI(commonButtonSize)
            Local max:Int = totalColumns
            If totalRows > max Then
                max = totalRows
            End If
            If max > 9 Then
                Exit jl1
            End If
            commonButtonSize = commonButtonSize Sar 1
        Wend
        Self.STANDARD_BUTTON_SIZE = commonButtonSize
        Self.NORMAL_BUTTON = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, Self.STANDARD_BUTTON_SIZE, Self.STANDARD_BUTTON_SIZE)
        Self.LARGE_BUTTON = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, Self.STANDARD_BUTTON_SIZE Shl 1, Self.STANDARD_BUTTON_SIZE Shl 1)
        Return Self
    End Method
End Type

Type CommonButtons_S
    Global jinst:CommonButtons_S
    Field instance:CommonButtons

    Function jc:CommonButtons_S()
        If jinst = Null Then
            jinst = New CommonButtons_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonButtons.jinit_CommonButtons()
    End Method
    

    Function getInstance:CommonButtons()
        Return CommonButtons_S.jc().instance
    End Function
End Type

