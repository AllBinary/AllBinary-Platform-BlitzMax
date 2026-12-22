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
            Local jhaN69889:TouchButtonInput = BasicTouchInputFactory_S.getInstance().UP; Local jhaN69961:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local UP:TouchButton = New TouchButton.jinit_TouchButton(jhaN69889, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.SECOND_FROM_BOTTOM_LEFT, jhaN69961, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN70035:TouchButtonInput = BasicTouchInputFactory_S.getInstance().DOWN; Local jhaN70107:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local DOWN:TouchButton = New TouchButton.jinit_TouchButton(jhaN70035, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_LEFT, jhaN70107, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN70181:TouchButtonInput = BasicTouchInputFactory_S.getInstance().LEFT; Local jhaN70253:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local LEFT:TouchButton = New TouchButton.jinit_TouchButton(jhaN70181, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_SECOND_FROM_RIGHT, jhaN70253, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN70327:TouchButtonInput = BasicTouchInputFactory_S.getInstance().RIGHT; Local jhaN70399:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local RIGHT:TouchButton = New TouchButton.jinit_TouchButton(jhaN70327, animationInterface, animationInterface, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_RIGHT, jhaN70399, touchButtonLocationHelper_l.getRowsRemainderHalf())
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

