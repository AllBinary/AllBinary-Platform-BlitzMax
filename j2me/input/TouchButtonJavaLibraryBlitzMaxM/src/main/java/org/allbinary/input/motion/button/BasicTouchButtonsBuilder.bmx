' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList CommonButtons TouchButtonLocationHelper BasicTouchButtonCellPositionFactory TouchButton BasicTouchInputFactory TouchButtonUpResource TouchButtonDownResource TouchButtonTurnLeftResource TouchButtonTurnRightResource BasicArrayListUtil Exception

Type BasicTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasicTouchButtonsBuilder:BasicTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_BasicTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
            Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            Local UP:TouchButton = TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().UP, TouchButtonUpResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local DOWN:TouchButton = TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().DOWN, TouchButtonDownResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_LEFT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local LEFT:TouchButton = TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().SPECIAL_BUTTON_FOUR, TouchButtonTurnLeftResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local RIGHT:TouchButton = TouchButton_S.createButton(BasicTouchInputFactory_S.getInstance().SPECIAL_BUTTON_THREE, TouchButtonTurnRightResource_S.getInstance(), commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_RIGHT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            list.add(UP)
            list.add(LEFT)
            list.add(RIGHT)
            list.add(DOWN)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET_LIST, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type BasicTouchButtonsBuilder_S
    Global jinst:BasicTouchButtonsBuilder_S

    Function jc:BasicTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New BasicTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

