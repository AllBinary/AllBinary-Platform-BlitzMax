' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList TouchButtonLocationHelper CommonButtons BasicTouchButtonCellPositionFactory TouchButton BasicTouchInputFactory TouchButtonStrafeLeftResource TouchButtonStrafeRightResource TouchButtonStartResource BasicArrayListUtil Exception

Type PreGameScrollSelectionTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PreGameScrollSelectionTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_PreGameScrollSelectionTouchButtonsBuilder:PreGameScrollSelectionTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_PreGameScrollSelectionTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.GET_LIST)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
            Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            Local jhaN69535:TouchButtonInput = BasicTouchInputFactory_S.getInstance().LEFT; Local jhaN69559:TouchButtonResource = TouchButtonStrafeLeftResource_S.getInstance(); Local jhaN69607:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local LEFT:TouchButton = TouchButton_S.createButton(jhaN69535, jhaN69559, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_LEFT, jhaN69607, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN69689:TouchButtonInput = BasicTouchInputFactory_S.getInstance().RIGHT; Local jhaN69713:TouchButtonResource = TouchButtonStrafeRightResource_S.getInstance(); Local jhaN69761:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local RIGHT:TouchButton = TouchButton_S.createButton(jhaN69689, jhaN69713, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_RIGHT, jhaN69761, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN69843:TouchButtonInput = BasicTouchInputFactory_S.getInstance().SPECIAL_BUTTON_FIVE; Local jhaN69867:TouchButtonResource = TouchButtonStartResource_S.getInstance(); Local jhaN69915:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local START:TouchButton = TouchButton_S.createButton(jhaN69843, jhaN69867, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.BOTTOM_RIGHT, jhaN69915, touchButtonLocationHelper_l.getRowsRemainderHalf())
            list.add(LEFT)
            list.add(RIGHT)
            list.add(START)
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET_LIST, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type PreGameScrollSelectionTouchButtonsBuilder_S
    Global jinst:PreGameScrollSelectionTouchButtonsBuilder_S

    Function jc:PreGameScrollSelectionTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New PreGameScrollSelectionTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

