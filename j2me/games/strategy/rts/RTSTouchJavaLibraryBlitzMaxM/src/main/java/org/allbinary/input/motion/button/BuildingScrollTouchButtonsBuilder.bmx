' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList TouchButtonLocationHelper CommonButtons BasicTouchButtonCellPositionFactory TouchButton BasicTouchInputFactory TouchButtonStrafeLeftResource TouchButtonStrafeRightResource BasicArrayListUtil Exception

Type BuildingScrollTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingScrollTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BuildingScrollTouchButtonsBuilder:BuildingScrollTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_BuildingScrollTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
            Local commonButtons_l:CommonButtons = CommonButtons(CommonButtons_S.getInstance())
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            Local LEFT:TouchButton = TouchButton(TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().LEFT, TouchButtonStrafeLeftResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_LEFT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf()))
            Local RIGHT:TouchButton = TouchButton(TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().RIGHT, TouchButtonStrafeRightResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_RIGHT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf()))
            list.add(LEFT)
            list.add(RIGHT)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type BuildingScrollTouchButtonsBuilder_S
    Global jinst:BuildingScrollTouchButtonsBuilder_S

    Function jc:BuildingScrollTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New BuildingScrollTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

