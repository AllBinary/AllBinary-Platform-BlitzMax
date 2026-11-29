' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Paintable BasicColor BasicColorSetUtil TouchButtonFactory BasicArrayList TouchButton Graphics

Type TouchButtonsPaintable Extends Paintable
    Field foregroundBasicColor:BasicColor
    Field foregroundColor:Int
    Field basicSetColorUtil:BasicColorSetUtil
    Field touchButtonFactory_TouchButtonsPaintable_t:TouchButtonFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonsPaintable()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.touchButtonFactory_TouchButtonsPaintable_t = TouchButtonFactory_S.getInstance()
    End Method
    

    Method jinit_TouchButtonsPaintable:TouchButtonsPaintable(basicColor_l:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_TouchButtonsPaintable()
        Self.foregroundBasicColor = basicColor_l
        Self.foregroundColor = basicColor_l.intValue()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Local list:BasicArrayList = Self.touchButtonFactory_TouchButtonsPaintable_t.getList()
        Self.basicSetColorUtil.setBasicColorP3(graphics_l, Self.foregroundBasicColor, Self.foregroundColor)
        Local touchButton_l:TouchButton
        If 1 Then
            Local index:Int = list.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            touchButton_l = TouchButton(list.objectArray[index])
            touchButton_l.paint(graphics_l)
            Wend
        End If
        If 1 Then
            Local index:Int = list.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            touchButton_l = TouchButton(list.objectArray[index])
            touchButton_l.paintHint(graphics_l)
            Wend
        End If
    End Method
End Type

Type TouchButtonsPaintable_S
    Global jinst:TouchButtonsPaintable_S

    Function jc:TouchButtonsPaintable_S()
        If jinst = Null Then
            jinst = New TouchButtonsPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

