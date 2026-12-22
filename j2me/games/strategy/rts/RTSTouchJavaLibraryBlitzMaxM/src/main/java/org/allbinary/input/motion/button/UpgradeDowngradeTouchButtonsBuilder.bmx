' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseTouchInput LogUtil BasicArrayListD BasicArrayList TouchButtonLocationHelper CellPositionFactory BasicTouchButtonCellPositionFactory CommonButtons TouchButton BasicTouchInputFactory TouchButtonUpgradeResource TouchButtonDowngradeResource BasicArrayListUtil Exception

Type UpgradeDowngradeTouchButtonsBuilder Extends BaseTouchInput
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpgradeDowngradeTouchButtonsBuilder()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_UpgradeDowngradeTouchButtonsBuilder:UpgradeDowngradeTouchButtonsBuilder()
        Self.jinit_BaseTouchInput()
        Self.jfields_UpgradeDowngradeTouchButtonsBuilder()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
            Local cellPositionFactory_l:CellPositionFactory = CellPositionFactory_S.getInstance()
            Local basicTouchButtonCellPositionFactory_l:BasicTouchButtonCellPositionFactory = New BasicTouchButtonCellPositionFactory.jinit_BasicTouchButtonCellPositionFactory()
            If (basicTouchButtonCellPositionFactory_l.SECOND_FROM_TOP_LEFT <> cellPositionFactory_l.NONE) And (basicTouchButtonCellPositionFactory_l.SECOND_FROM_TOP_RIGHT <> cellPositionFactory_l.NONE) Then
                Local commonButtons_l:CommonButtons = CommonButtons_S.getInstance()
                Local jhaN69811:TouchButtonInput = BasicTouchInputFactory_S.getInstance().SPECIAL_BUTTON_TWO; Local jhaN69835:TouchButtonResource = TouchButtonUpgradeResource_S.getInstance(); Local jhaN69883:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local UP:TouchButton = TouchButton_S.createButton(jhaN69811, jhaN69835, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.SECOND_FROM_TOP_LEFT, jhaN69883, touchButtonLocationHelper_l.getRowsRemainderHalf())
                Local jhaN69965:TouchButtonInput = BasicTouchInputFactory_S.getInstance().SPECIAL_BUTTON_ONE; Local jhaN69989:TouchButtonResource = TouchButtonDowngradeResource_S.getInstance(); Local jhaN70037:Int = touchButtonLocationHelper_l.getColumnsRemainderHalf(); Local DOWN:TouchButton = TouchButton_S.createButton(jhaN69965, jhaN69989, commonButtons_l.NORMAL_BUTTON, basicTouchButtonCellPositionFactory_l.SECOND_FROM_TOP_RIGHT, jhaN70037, touchButtonLocationHelper_l.getRowsRemainderHalf())
                list.add(UP)
                list.add(DOWN)
            End If
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
End Type

Type UpgradeDowngradeTouchButtonsBuilder_S
    Global jinst:UpgradeDowngradeTouchButtonsBuilder_S

    Function jc:UpgradeDowngradeTouchButtonsBuilder_S()
        If jinst = Null Then
            jinst = New UpgradeDowngradeTouchButtonsBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

