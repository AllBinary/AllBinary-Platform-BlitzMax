' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.configuration
' juses StringUtil BasicColorFactory BasicColor BasicArrayListD BasicArrayList MotionGestureToMotionGestureActionAssociation CompleteMotionGestureInputEvent

Type MotionGestureConfiguration Extends JObject
    Field diagonalMotionGestureAllowed_MotionGestureConfiguration:Int
    Field diagonalTolerance_MotionGestureConfiguration:Int
    Field minimumMotionGesture_MotionGestureConfiguration:Int
    Field button_MotionGestureConfiguration:String
    Field color_MotionGestureConfiguration:BasicColor
    Field executingActions_MotionGestureConfiguration:Int
    Field mouseButtonMask_MotionGestureConfiguration:Int
    Field activeCommands_MotionGestureConfiguration:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionGestureConfiguration()
        Self.diagonalMotionGestureAllowed_MotionGestureConfiguration = True
        Self.diagonalTolerance_MotionGestureConfiguration = 7
        Self.minimumMotionGesture_MotionGestureConfiguration = 9
        Self.button_MotionGestureConfiguration = StringUtil_S.getInstance().EMPTY_STRING
        Self.color_MotionGestureConfiguration = BasicColorFactory_S.getInstance().BLUE
        Self.executingActions_MotionGestureConfiguration = True
        Self.mouseButtonMask_MotionGestureConfiguration = 0
        Self.activeCommands_MotionGestureConfiguration = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_MotionGestureConfiguration:MotionGestureConfiguration()
        Self.jfields_MotionGestureConfiguration()
        Return Self
    End Method
    

    Method addMotionGestureAction(list:BasicArrayList, commandAction:CompleteMotionGestureInputEvent)
        Self.activeCommands_MotionGestureConfiguration.add(New MotionGestureToMotionGestureActionAssociation.jinit_MotionGestureToMotionGestureActionAssociation(list, commandAction))
    End Method
    

    Method clearMotionGestureAction()
        Self.activeCommands_MotionGestureConfiguration.clear()
    End Method
    

    Method getAssociateCommandActionsList:BasicArrayList()
        Return Self.activeCommands_MotionGestureConfiguration
    End Method
    

    Method isDiagonalMotionGestureAllowed:Int()
        Return Self.diagonalMotionGestureAllowed_MotionGestureConfiguration
    End Method
    

    Method isExecutingActionsAllowed:Int()
        Return Self.executingActions_MotionGestureConfiguration
    End Method
    

    Method setExecutingActionsAllowed(executingActionAllowed:Int)
        Self.executingActions_MotionGestureConfiguration = executingActionAllowed
    End Method
    

    Method setDiagonalMotionGestureAllowed(diagonalMotionGestureAllowed:Int)
        Self.diagonalMotionGestureAllowed_MotionGestureConfiguration = diagonalMotionGestureAllowed
    End Method
    

    Method getDiagonalTolerance:Int()
        Return Self.diagonalTolerance_MotionGestureConfiguration
    End Method
    

    Method setDiagonalTolerance(diagonalTolerance:Int)
        Self.diagonalTolerance_MotionGestureConfiguration = diagonalTolerance
    End Method
    

    Method getMinimumMotionGesture:Int()
        Return Self.minimumMotionGesture_MotionGestureConfiguration
    End Method
    

    Method setMinimumMotionGesture(minimumMotionGesture:Int)
        Self.minimumMotionGesture_MotionGestureConfiguration = minimumMotionGesture
    End Method
    

    Method getButton:String()
        Return Self.button_MotionGestureConfiguration
    End Method
    

    Method setButton(button:String)
        Self.button_MotionGestureConfiguration = button
    End Method
    

    Method getColor:BasicColor()
        Return Self.color_MotionGestureConfiguration
    End Method
    

    Method setColor(color:BasicColor)
        Self.color_MotionGestureConfiguration = color
    End Method
    

    Method getMouseButtonMask:Int()
        Return Self.mouseButtonMask_MotionGestureConfiguration
    End Method
    

    Method setMouseButtonMask(mouseButtonMask:Int)
        Self.mouseButtonMask_MotionGestureConfiguration = mouseButtonMask
    End Method
End Type

Type MotionGestureConfiguration_S
    Global jinst:MotionGestureConfiguration_S

    Function jc:MotionGestureConfiguration_S()
        If jinst = Null Then
            jinst = New MotionGestureConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

