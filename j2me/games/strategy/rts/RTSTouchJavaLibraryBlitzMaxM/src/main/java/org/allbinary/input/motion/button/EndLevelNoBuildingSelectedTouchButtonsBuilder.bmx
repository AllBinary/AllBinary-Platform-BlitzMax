' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonsListBuilder LogUtil BasicArrayListD BasicArrayList BasicTouchButtonsBuilder BuildingScrollTouchButtonsBuilder BasicArrayListUtil Exception

Type EndLevelNoBuildingSelectedTouchButtonsBuilder Extends TouchButtonsListBuilder
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EndLevelNoBuildingSelectedTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder:EndLevelNoBuildingSelectedTouchButtonsBuilder()
        Self.jinit_TouchButtonsListBuilder()
        Self.jfields_EndLevelNoBuildingSelectedTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            list.addAllList(New BasicTouchButtonsBuilder.jinit_BasicTouchButtonsBuilder().getList())
            list.addAllList(New BuildingScrollTouchButtonsBuilder.jinit_BuildingScrollTouchButtonsBuilder().getList())
            Self.addList(list)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type EndLevelNoBuildingSelectedTouchButtonsBuilder_S
    Global jinst:EndLevelNoBuildingSelectedTouchButtonsBuilder_S

    Function jc:EndLevelNoBuildingSelectedTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New EndLevelNoBuildingSelectedTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

