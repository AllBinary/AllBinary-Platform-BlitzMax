' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList BasicTouchButtonsBuilder BuildingScrollTouchButtonsBuilder BasicArrayListUtil Exception

Type NoBuildingSelectedTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoBuildingSelectedTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_NoBuildingSelectedTouchButtonsBuilder:NoBuildingSelectedTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_NoBuildingSelectedTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            list.addAllList(New BasicTouchButtonsBuilder.jinit_BasicTouchButtonsBuilder().getList())
            list.addAllList(New BuildingScrollTouchButtonsBuilder.jinit_BuildingScrollTouchButtonsBuilder().getList())
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type NoBuildingSelectedTouchButtonsBuilder_S
    Global jinst:NoBuildingSelectedTouchButtonsBuilder_S

    Function jc:NoBuildingSelectedTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New NoBuildingSelectedTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

