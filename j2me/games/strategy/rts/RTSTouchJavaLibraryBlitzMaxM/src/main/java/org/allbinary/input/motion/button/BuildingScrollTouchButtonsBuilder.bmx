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
            Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            Local jhaN69509:TouchButtonInput = BasicTouchInputFactory_S.getInstance().LEFT; Local jhaN69533:TouchButtonResource = TouchButtonStrafeLeftResource_S.getInstance(); Local jhaN69581:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local LEFT:TouchButton = TouchButton_S.createButton(jhaN69509, jhaN69533, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_LEFT, jhaN69581, touchButtonLocationHelper_l.getRowsRemainderHalf())
            Local jhaN69663:TouchButtonInput = BasicTouchInputFactory_S.getInstance().RIGHT; Local jhaN69687:TouchButtonResource = TouchButtonStrafeRightResource_S.getInstance(); Local jhaN69735:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local RIGHT:TouchButton = TouchButton_S.createButton(jhaN69663, jhaN69687, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.TOP_RIGHT, jhaN69735, touchButtonLocationHelper_l.getRowsRemainderHalf())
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

