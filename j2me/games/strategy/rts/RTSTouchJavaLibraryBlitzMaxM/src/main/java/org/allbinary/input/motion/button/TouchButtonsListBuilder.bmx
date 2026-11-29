' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput BasicArrayListD BasicArrayList

Type TouchButtonsListBuilder Extends BaseTouchInput
    Field baseTouchInputList_TouchButtonsListBuilder:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonsListBuilder()
        Self.baseTouchInputList_TouchButtonsListBuilder = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_TouchButtonsListBuilder:TouchButtonsListBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_TouchButtonsListBuilder()
        Return Self
    End Method
    

    Method addList(list:BasicArrayList)
        Local size:Int = Self.baseTouchInputList_TouchButtonsListBuilder.size()
        Local baseTouchInput_l:BaseTouchInput
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            baseTouchInput_l = BaseTouchInput(Self.baseTouchInputList_TouchButtonsListBuilder.get(index))
            list.addAllList(baseTouchInput_l.getList())
                index :+ 1
            Wend
        End If
    End Method
    

    Method add(baseTouchInput_l:BaseTouchInput)
        Self.baseTouchInputList_TouchButtonsListBuilder.add(baseTouchInput_l)
    End Method
End Type

Type TouchButtonsListBuilder_S
    Global jinst:TouchButtonsListBuilder_S

    Function jc:TouchButtonsListBuilder_S()
        If jinst = Null Then
            jinst = New TouchButtonsListBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

