' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList TouchButtonLocationHelper BasicTouchButtonCellPositionFactory CommonButtons NullAnimationFactory Animation TouchButton BasicTouchInputFactory BasicArrayListUtil Exception

Type BasicNeededTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicNeededTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasicNeededTouchButtonsBuilder:BasicNeededTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_BasicNeededTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
            Local animationInterface:Animation = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
            Local UP:TouchButton = New TouchButton.jinit_TouchButton(BasicTouchInputFactory_S.getInstance().UP, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local DOWN:TouchButton = New TouchButton.jinit_TouchButton(BasicTouchInputFactory_S.getInstance().DOWN, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_LEFT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local LEFT:TouchButton = New TouchButton.jinit_TouchButton(BasicTouchInputFactory_S.getInstance().LEFT, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local RIGHT:TouchButton = New TouchButton.jinit_TouchButton(BasicTouchInputFactory_S.getInstance().RIGHT, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_RIGHT, touchButtonLocationHelper_l.getColumnsRemainderHalf(), touchButtonLocationHelper_l.getRowsRemainderHalf())
            list.add(UP)
            list.add(DOWN)
            list.add(LEFT)
            list.add(RIGHT)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET_LIST, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type BasicNeededTouchButtonsBuilder_S
    Global jinst:BasicNeededTouchButtonsBuilder_S

    Function jc:BasicNeededTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New BasicNeededTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

