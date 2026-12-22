' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses CommonStrings CanvasStrings StringUtil BasicArrayListD BasicArrayList NullDisplayable Displayable NullWaitGameRunnable GameRunnable GameInputMappingCanvas GameInputMappingInstructionsCanvas HighScoresCanvas MyCanvas PreLogUtil StringMaker NullRunnable CommonSeps Features SWTUtil OpenGLFeatureFactory J2MEUtil DemoCanvas AllBinaryGameCanvas GraphicsStrings

Type CurrentDisplayableFactory Extends JObject
    Field commonStrings_CurrentDisplayableFactory_t:CommonStrings
    Field canvasStrings_CurrentDisplayableFactory_t:CanvasStrings
    Field stringUtil_CurrentDisplayableFactory_t:StringUtil
    Field SET_DISPLAYABLE_CurrentDisplayableFactory:String
    Field SET_RUNNABLE_CurrentDisplayableFactory:String
    Field CLEAR_RUNNABLE_CurrentDisplayableFactory:String
    Field SET_USED_RUNNABLE_CurrentDisplayableFactory:String
    Field RUNNABLE_CurrentDisplayableFactory_u8_t:String
    Field RUNNABLE_WAS_ALREADY_IN_USE_CurrentDisplayableFactory:String
    Field DEFAULT_CHILD_NAME_LIST:BasicArrayList
    Field displayable_CurrentDisplayableFactory_t:Displayable
    Field openGlReadydisplayable_CurrentDisplayableFactory:Displayable
    Field runnable_CurrentDisplayableFactory_u0_t:GameRunnable
    Field usedRunnable_CurrentDisplayableFactory:GameRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CurrentDisplayableFactory()
        Self.commonStrings_CurrentDisplayableFactory_t = CommonStrings_S.getInstance()
        Self.canvasStrings_CurrentDisplayableFactory_t = CanvasStrings_S.getInstance()
        Self.stringUtil_CurrentDisplayableFactory_t = StringUtil_S.getInstance()
        Self.SET_DISPLAYABLE_CurrentDisplayableFactory = "setDisplayable"
        Self.SET_RUNNABLE_CurrentDisplayableFactory = "setRunnable"
        Self.CLEAR_RUNNABLE_CurrentDisplayableFactory = "clearRunnable"
        Self.SET_USED_RUNNABLE_CurrentDisplayableFactory = "setUsedRunnable"
        Self.RUNNABLE_CurrentDisplayableFactory_u8_t = "Runnable: "
        Self.RUNNABLE_WAS_ALREADY_IN_USE_CurrentDisplayableFactory = "Runnable was already in use: "
        Self.DEFAULT_CHILD_NAME_LIST = New BasicArrayListD.jinit_BasicArrayListD()
        Self.displayable_CurrentDisplayableFactory_t = NullDisplayable_S.getInstance()
        Self.openGlReadydisplayable_CurrentDisplayableFactory = NullDisplayable_S.getInstance()
        Self.runnable_CurrentDisplayableFactory_u0_t = NullWaitGameRunnable_S.getInstance()
        Self.usedRunnable_CurrentDisplayableFactory = NullWaitGameRunnable_S.getInstance()
    End Method
    

    Method jinit_CurrentDisplayableFactory:CurrentDisplayableFactory()
        Self.jfields_CurrentDisplayableFactory()
        Self.DEFAULT_CHILD_NAME_LIST.add(Self.canvasStrings_CurrentDisplayableFactory_t.ABOUT)
        Self.DEFAULT_CHILD_NAME_LIST.add(Self.canvasStrings_CurrentDisplayableFactory_t.OPTIONS)
        Self.DEFAULT_CHILD_NAME_LIST.add(GameInputMappingCanvas_S.jc().NAME)
        Self.DEFAULT_CHILD_NAME_LIST.add(GameInputMappingInstructionsCanvas_S.jc().NAME)
        Self.DEFAULT_CHILD_NAME_LIST.add(HighScoresCanvas_S.jc().NAME)
        Return Self
    End Method
    

    Method setMyCanvas(displayable_l:MyCanvas)
        If (MyCanvas(Self.displayable_CurrentDisplayableFactory_t) <> Null) Then
            If displayable_l.hasChild(MyCanvas(Self.displayable_CurrentDisplayableFactory_t)) Then
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Child Displayable is already set for: ").append(Self.stringUtil_CurrentDisplayableFactory_t.toString(displayable_l)).toString(), Self, Self.SET_DISPLAYABLE_CurrentDisplayableFactory)
                Return
            End If
        End If
        Self.setDisplayable(displayable_l)
    End Method
    

    Method setDisplayable(displayable_l:Displayable)
        Self.displayable_CurrentDisplayableFactory_t = displayable_l
        Self.setOpenGlReadydisplayable(displayable_l)
    End Method
    

    Method setOpenGlReadydisplayable(openGlReadydisplayable:Displayable)
        Self.openGlReadydisplayable_CurrentDisplayableFactory = openGlReadydisplayable
        Self.update()
    End Method
    

    Method getOpenGlReadydisplayable:Displayable()
        Return Self.openGlReadydisplayable_CurrentDisplayableFactory
    End Method
    

    Method setRunnable(runnable:GameRunnable)
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(runnable)).toString(), Self, Self.SET_RUNNABLE_CurrentDisplayableFactory)
        Self.runnable_CurrentDisplayableFactory_u0_t = runnable
        If Self.usedRunnable_CurrentDisplayableFactory <> Self.runnable_CurrentDisplayableFactory_u0_t Then
            Self.update()
        Else
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.RUNNABLE_WAS_ALREADY_IN_USE_CurrentDisplayableFactory).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(runnable)).toString(), Self, Self.SET_RUNNABLE_CurrentDisplayableFactory)
        End If
    End Method
    

    Method clearRunnable()
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(NullRunnable_S.getInstance())).toString(), Self, Self.CLEAR_RUNNABLE_CurrentDisplayableFactory)
        Self.setUsedRunnable(NullWaitGameRunnable_S.getInstance())
    End Method
    

    Method update()
        If 1 Then
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            Local features_l:Features = Features_S.getInstance()
            Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
            stringMaker_l.append(Self.stringUtil_CurrentDisplayableFactory_t.toString(Self.openGlReadydisplayable_CurrentDisplayableFactory))
            If SWTUtil_S.jc().isSWT And (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
                PreLogUtil_S.put(stringMaker_l.append(commonSeps_l.SPACE).append(SWTUtil_S.jc().SWT).append(commonSeps_l.SPACE).append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(NullRunnable_S.getInstance())).toString(), Self, Self.commonStrings_CurrentDisplayableFactory_t.UPDATE)
                Self.setUsedRunnable(NullWaitGameRunnable_S.getInstance())
            ElseIf J2MEUtil_S.isHTML() Then
                PreLogUtil_S.put(stringMaker_l.append(commonSeps_l.SPACE).append(GraphicsStrings_S.getInstance().HTML).append(commonSeps_l.SPACE).append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(Self.runnable_CurrentDisplayableFactory_u0_t)).toString(), Self, Self.commonStrings_CurrentDisplayableFactory_t.UPDATE)
                Self.setUsedRunnable(Self.runnable_CurrentDisplayableFactory_u0_t)
            ElseIf ((jcast_CurrentDisplayableFactory_democanvas(Self.openGlReadydisplayable_CurrentDisplayableFactory) <> Null) Or (jcast_CurrentDisplayableFactory_allbinarygamecanvas(Self.openGlReadydisplayable_CurrentDisplayableFactory) <> Null)) Or features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
                PreLogUtil_S.put(stringMaker_l.append(commonSeps_l.SPACE).append(OpenGLFeatureFactory_S.getInstance().OPENGL.toString()).append(commonSeps_l.SPACE).append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(Self.runnable_CurrentDisplayableFactory_u0_t)).toString(), Self, Self.commonStrings_CurrentDisplayableFactory_t.UPDATE)
                Self.setUsedRunnable(Self.runnable_CurrentDisplayableFactory_u0_t)
            Else
                PreLogUtil_S.put(stringMaker_l.append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(NullRunnable_S.getInstance())).toString(), Self, Self.commonStrings_CurrentDisplayableFactory_t.UPDATE)
                Self.setUsedRunnable(NullWaitGameRunnable_S.getInstance())
            End If
        End If
    End Method
    

    Method getDisplayable:Displayable()
        Return Self.displayable_CurrentDisplayableFactory_t
    End Method
    

    Method getUsedRunnable:GameRunnable()
        Return Self.usedRunnable_CurrentDisplayableFactory
    End Method
    

    Method setUsedRunnable(usedRunnable:GameRunnable)
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.RUNNABLE_CurrentDisplayableFactory_u8_t).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(Self.runnable_CurrentDisplayableFactory_u0_t)).append(CommonSeps_S.getInstance().COLON_SEP).append(Self.stringUtil_CurrentDisplayableFactory_t.toString(usedRunnable)).toString(), Self, Self.SET_USED_RUNNABLE_CurrentDisplayableFactory)
        Self.usedRunnable_CurrentDisplayableFactory = usedRunnable
    End Method
End Type

Type CurrentDisplayableFactory_S
    Global jinst:CurrentDisplayableFactory_S
    Field instance:CurrentDisplayableFactory

    Function jc:CurrentDisplayableFactory_S()
        If jinst = Null Then
            jinst = New CurrentDisplayableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CurrentDisplayableFactory.jinit_CurrentDisplayableFactory()
    End Method
    

    Function getInstance:CurrentDisplayableFactory()
        Return CurrentDisplayableFactory_S.jc().instance
    End Function
End Type

Function jcast_CurrentDisplayableFactory_democanvas:DemoCanvas(o:Object)
    Return DemoCanvas(o)
End Function

Function jcast_CurrentDisplayableFactory_allbinarygamecanvas:AllBinaryGameCanvas(o:Object)
    Return AllBinaryGameCanvas(o)
End Function

