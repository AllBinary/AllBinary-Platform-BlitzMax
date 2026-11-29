' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me
' juses JFrame FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener LogUtil CommonStrings GuiLog XslHelper FileJDialog RotateJDialog Dimension JToolBar JButton JPanel JTabbedPane JLabel JMenuBar JMenu JMenuItem WindowAdapter WindowEvent ActionListener ActionEvent MouseAdapter MouseEvent BorderLayout GridLayout ChangeListener ChangeEvent CommonLabels MyCanvasEventService MyCanvasEvent MyCanvasEventSource Exception JSystem DomHelper Document WorkAreaJPanel WorkAreaDom WorkAreaJPanelInterface File NewWorkAreaJDialog LOGGING JInteger HashMap Thread Runnable KeyEvent AngleFactory SmallIntegerSingletonFactory

Type MyFrame Extends JFrame Implements FileJDialogListenerInterface, HashMapJDialogListenerInterface, KeyListener
    Field logUtil_t:LogUtil
    Field commonStrings_MyFrame_t:CommonStrings
    Field guiLog_MyFrame_t:GuiLog
    Field xslHelper_MyFrame_t:XslHelper
    Field JAVA_TEMPLATE_MyFrame:String
    Field SAVEEXTENSION_MyFrame:String
    Field JAVAEXTENSION_MyFrame:String
    Field fileJDialog_MyFrame_t:FileJDialog
    Field rotateJDialog_MyFrame_t:RotateJDialog
    Field animateJButton_MyFrame:JButton
    Field autoDamageJMenuItem_MyFrame:JMenuItem
    Field autoExplodeJMenuItem_MyFrame:JMenuItem
    Field autoGrowJMenuItem_MyFrame:JMenuItem
    Field autoRotateGenerationJMenuItem_MyFrame:JMenuItem
    Field autoSheildMenuItem_MyFrame:JMenuItem
    Field autoShrinkJMenuItem_MyFrame:JMenuItem
    Field centerJMenuItem_MyFrame:JMenuItem
    Field copyJMenuItem1_MyFrame:JMenuItem
    Field exitJMenuItem_MyFrame:JMenuItem
    Field explodeAllJMenuItem_MyFrame:JMenuItem
    Field exportJMenuItem1_MyFrame:JMenuItem
    Field fileJMenu_MyFrame:JMenu
    Field frameJMenu_MyFrame:JMenu
    Field generateJMenu_MyFrame:JMenu
    Field insertAfterJMenuItem_MyFrame:JMenuItem
    Field insertBeforeJMenuItem_MyFrame:JMenuItem
    Field jButton1_MyFrame:JButton
    Field jButton2_MyFrame:JButton
    Field jButton3_MyFrame:JButton
    Field jButton4_MyFrame:JButton
    Field jButton41_MyFrame:JButton
    Field jButton5_MyFrame:JButton
    Field jMenu1_MyFrame:JMenu
    Field jMenuItem1_MyFrame:JMenuItem
    Field jPanel1_MyFrame:JPanel
    Field jTabbedPane_MyFrame_t:JTabbedPane
    Field jToolBar1_MyFrame:JToolBar
    Field mainJPanel_MyFrame:JPanel
    Field menuJMenuBar_MyFrame:JMenuBar
    Field newJMenuItem_MyFrame:JMenuItem
    Field nextFrameJMenuItem_MyFrame:JMenuItem
    Field objectJMenu_MyFrame:JMenu
    Field openJButton_MyFrame:JButton
    Field openJMenuItem_MyFrame:JMenuItem
    Field playJButton_MyFrame:JButton
    Field previousFrameJMenuItem_MyFrame:JMenuItem
    Field removeJMenuItem_MyFrame:JMenuItem
    Field saveAsJMenuItem_MyFrame:JMenuItem
    Field saveJButton_MyFrame:JButton
    Field saveJMenuItem_MyFrame:JMenuItem
    Field statusJPanel_MyFrame:JPanel
    Field stopJjButton_MyFrame:JButton
    Field viewJMenu_MyFrame:JMenu
    Field zoomInJMenuItem_MyFrame:JMenuItem
    Field zoomOutJMenuItem_MyFrame:JMenuItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyFrame()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_MyFrame_t = CommonStrings_S.getInstance()
        Self.guiLog_MyFrame_t = GuiLog_S.getInstance()
        Self.xslHelper_MyFrame_t = XslHelper_S.getInstance()
        Self.JAVA_TEMPLATE_MyFrame = "svgExport.xsl"
        Self.SAVEEXTENSION_MyFrame = ".gxml"
        Self.JAVAEXTENSION_MyFrame = ".javax"
    End Method
    

    Method jinit_MyFrame:MyFrame()
        Self.jinit_JFrame()
        Self.jfields_MyFrame()
        Self.initComponents()
        Self.setSize(New Dimension.jinit_Dimension(550, 400))
        Self.mainJPanel_MyFrame.setSize(New Dimension.jinit_Dimension(550, 400))
        Self.jTabbedPane_MyFrame_t.setSize(New Dimension.jinit_Dimension(550, 400))
        Self.fileJDialog_MyFrame_t = New FileJDialog.jinit_FileJDialog()
        Self.fileJDialog_MyFrame_t.addFinishedListener(Self)
        Self.rotateJDialog_MyFrame_t = New RotateJDialog.jinit_RotateJDialog(Self, False)
        Return Self
    End Method
    

    Method initComponents()
        Self.jToolBar1_MyFrame = New JToolBar.jinit_JToolBar()
        Self.jButton2_MyFrame = New JButton.jinit_JButton()
        Self.saveJButton_MyFrame = New JButton.jinit_JButton()
        Self.jButton1_MyFrame = New JButton.jinit_JButton()
        Self.openJButton_MyFrame = New JButton.jinit_JButton()
        Self.jButton3_MyFrame = New JButton.jinit_JButton()
        Self.jButton4_MyFrame = New JButton.jinit_JButton()
        Self.jButton41_MyFrame = New JButton.jinit_JButton()
        Self.jButton5_MyFrame = New JButton.jinit_JButton()
        Self.animateJButton_MyFrame = New JButton.jinit_JButton()
        Self.playJButton_MyFrame = New JButton.jinit_JButton()
        Self.stopJjButton_MyFrame = New JButton.jinit_JButton()
        Self.jPanel1_MyFrame = New JPanel.jinit_JPanel()
        Self.mainJPanel_MyFrame = New JPanel.jinit_JPanel()
        Self.jTabbedPane_MyFrame_t = New JTabbedPane.jinit_JTabbedPane()
        Self.statusJPanel_MyFrame = New JPanel.jinit_JPanel()
        MyFrame_S.jc().statusJLabel = New JLabel.jinit_JLabel()
        Self.menuJMenuBar_MyFrame = New JMenuBar.jinit_JMenuBar()
        Self.fileJMenu_MyFrame = New JMenu.jinit_JMenu()
        Self.newJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.openJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.saveJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.saveAsJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.exportJMenuItem1_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.exitJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.viewJMenu_MyFrame = New JMenu.jinit_JMenu()
        Self.zoomInJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.zoomOutJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.objectJMenu_MyFrame = New JMenu.jinit_JMenu()
        Self.explodeAllJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.frameJMenu_MyFrame = New JMenu.jinit_JMenu()
        Self.previousFrameJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.nextFrameJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.removeJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.copyJMenuItem1_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.insertAfterJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.insertBeforeJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.generateJMenu_MyFrame = New JMenu.jinit_JMenu()
        Self.centerJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoDamageJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoExplodeJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoGrowJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.jMenuItem1_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoRotateGenerationJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoSheildMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.autoShrinkJMenuItem_MyFrame = New JMenuItem.jinit_JMenuItem()
        Self.jMenu1_MyFrame = New JMenu.jinit_JMenu()
        Self.addWindowListener(New MyFrame_j1.jinit_MyFrame_j1(Self))
        Self.jButton2_MyFrame.setText("New")
        Self.jButton2_MyFrame.addActionListener(New MyFrame_j2.jinit_MyFrame_j2(Self))
        Self.jToolBar1_MyFrame.add(Self.jButton2_MyFrame)
        Self.saveJButton_MyFrame.setText("Save")
        Self.saveJButton_MyFrame.addActionListener(New MyFrame_j3.jinit_MyFrame_j3(Self))
        Self.jToolBar1_MyFrame.add(Self.saveJButton_MyFrame)
        Self.jButton1_MyFrame.setText("Export")
        Self.jButton1_MyFrame.addActionListener(New MyFrame_j4.jinit_MyFrame_j4(Self))
        Self.jToolBar1_MyFrame.add(Self.jButton1_MyFrame)
        Self.openJButton_MyFrame.setText("Open")
        Self.openJButton_MyFrame.addActionListener(New MyFrame_j5.jinit_MyFrame_j5(Self))
        Self.jToolBar1_MyFrame.add(Self.openJButton_MyFrame)
        Self.jButton3_MyFrame.setText("Copy")
        Self.jToolBar1_MyFrame.add(Self.jButton3_MyFrame)
        Self.jButton4_MyFrame.setText("Insert Before")
        Self.jToolBar1_MyFrame.add(Self.jButton4_MyFrame)
        Self.jButton41_MyFrame.setText("Insert After")
        Self.jToolBar1_MyFrame.add(Self.jButton41_MyFrame)
        Self.jButton5_MyFrame.setText("Delete")
        Self.jToolBar1_MyFrame.add(Self.jButton5_MyFrame)
        Self.animateJButton_MyFrame.setText("AnimateEdit")
        Self.jToolBar1_MyFrame.add(Self.animateJButton_MyFrame)
        Self.playJButton_MyFrame.setText("Play")
        Self.playJButton_MyFrame.addMouseListener(New MyFrame_j6.jinit_MyFrame_j6(Self))
        Self.jToolBar1_MyFrame.add(Self.playJButton_MyFrame)
        Self.stopJjButton_MyFrame.setText("Stop")
        Self.stopJjButton_MyFrame.addMouseListener(New MyFrame_j7.jinit_MyFrame_j7(Self))
        Self.jToolBar1_MyFrame.add(Self.stopJjButton_MyFrame)
        Self.getContentPane().add(Self.jToolBar1_MyFrame, BorderLayout_S.jc().NORTH)
        Self.jPanel1_MyFrame.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.mainJPanel_MyFrame.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.jTabbedPane_MyFrame_t.setMinimumSize(New Dimension.jinit_Dimension(550, 400))
        Self.jTabbedPane_MyFrame_t.addChangeListener(New MyFrame_j8.jinit_MyFrame_j8(Self))
        Self.mainJPanel_MyFrame.add(Self.jTabbedPane_MyFrame_t)
        Self.jPanel1_MyFrame.add(Self.mainJPanel_MyFrame)
        Self.getContentPane().add(Self.jPanel1_MyFrame, BorderLayout_S.jc().CENTER)
        Self.statusJPanel_MyFrame.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        MyFrame_S.jc().statusJLabel.setText("Status Bar")
        Self.statusJPanel_MyFrame.add(MyFrame_S.jc().statusJLabel)
        Self.getContentPane().add(Self.statusJPanel_MyFrame, BorderLayout_S.jc().SOUTH)
        Self.fileJMenu_MyFrame.setText("File")
        Self.fileJMenu_MyFrame.addActionListener(New MyFrame_j9.jinit_MyFrame_j9(Self))
        Self.newJMenuItem_MyFrame.setText("New")
        Self.newJMenuItem_MyFrame.addActionListener(New MyFrame_j10.jinit_MyFrame_j10(Self))
        Self.fileJMenu_MyFrame.add(Self.newJMenuItem_MyFrame)
        Self.openJMenuItem_MyFrame.setText("Open")
        Self.openJMenuItem_MyFrame.addActionListener(New MyFrame_j11.jinit_MyFrame_j11(Self))
        Self.fileJMenu_MyFrame.add(Self.openJMenuItem_MyFrame)
        Self.saveJMenuItem_MyFrame.setText("Save")
        Self.saveJMenuItem_MyFrame.addMouseListener(New MyFrame_j12.jinit_MyFrame_j12(Self))
        Self.fileJMenu_MyFrame.add(Self.saveJMenuItem_MyFrame)
        Self.saveAsJMenuItem_MyFrame.setText("SaveAs")
        Self.fileJMenu_MyFrame.add(Self.saveAsJMenuItem_MyFrame)
        Self.exportJMenuItem1_MyFrame.setText("Export")
        Self.exportJMenuItem1_MyFrame.addActionListener(New MyFrame_j13.jinit_MyFrame_j13(Self))
        Self.fileJMenu_MyFrame.add(Self.exportJMenuItem1_MyFrame)
        Self.exitJMenuItem_MyFrame.setText("Exit")
        Self.exitJMenuItem_MyFrame.addActionListener(New MyFrame_j14.jinit_MyFrame_j14(Self))
        Self.fileJMenu_MyFrame.add(Self.exitJMenuItem_MyFrame)
        Self.menuJMenuBar_MyFrame.add(Self.fileJMenu_MyFrame)
        Self.viewJMenu_MyFrame.setText("View")
        Self.zoomInJMenuItem_MyFrame.setText("Zoom In")
        Self.zoomInJMenuItem_MyFrame.addMouseListener(New MyFrame_j15.jinit_MyFrame_j15(Self))
        Self.viewJMenu_MyFrame.add(Self.zoomInJMenuItem_MyFrame)
        Self.zoomOutJMenuItem_MyFrame.setText("Zoom Out")
        Self.zoomOutJMenuItem_MyFrame.addMouseListener(New MyFrame_j16.jinit_MyFrame_j16(Self))
        Self.viewJMenu_MyFrame.add(Self.zoomOutJMenuItem_MyFrame)
        Self.menuJMenuBar_MyFrame.add(Self.viewJMenu_MyFrame)
        Self.objectJMenu_MyFrame.setText("Objects")
        Self.explodeAllJMenuItem_MyFrame.setText("Explode All")
        Self.explodeAllJMenuItem_MyFrame.addMouseListener(New MyFrame_j17.jinit_MyFrame_j17(Self))
        Self.objectJMenu_MyFrame.add(Self.explodeAllJMenuItem_MyFrame)
        Self.menuJMenuBar_MyFrame.add(Self.objectJMenu_MyFrame)
        Self.frameJMenu_MyFrame.setText("Frame")
        Self.frameJMenu_MyFrame.addActionListener(New MyFrame_j18.jinit_MyFrame_j18(Self))
        Self.previousFrameJMenuItem_MyFrame.setText("Previous")
        Self.frameJMenu_MyFrame.add(Self.previousFrameJMenuItem_MyFrame)
        Self.nextFrameJMenuItem_MyFrame.setText(CommonLabels_S.getInstance().NEXT_)
        Self.frameJMenu_MyFrame.add(Self.nextFrameJMenuItem_MyFrame)
        Self.removeJMenuItem_MyFrame.setText("Remove")
        Self.frameJMenu_MyFrame.add(Self.removeJMenuItem_MyFrame)
        Self.copyJMenuItem1_MyFrame.setText("Copy")
        Self.frameJMenu_MyFrame.add(Self.copyJMenuItem1_MyFrame)
        Self.insertAfterJMenuItem_MyFrame.setText("Ins After")
        Self.frameJMenu_MyFrame.add(Self.insertAfterJMenuItem_MyFrame)
        Self.insertBeforeJMenuItem_MyFrame.setText("Ins Before")
        Self.frameJMenu_MyFrame.add(Self.insertBeforeJMenuItem_MyFrame)
        Self.menuJMenuBar_MyFrame.add(Self.frameJMenu_MyFrame)
        Self.generateJMenu_MyFrame.setText("Generate")
        Self.centerJMenuItem_MyFrame.setText("Center")
        Self.centerJMenuItem_MyFrame.addActionListener(New MyFrame_j19.jinit_MyFrame_j19(Self))
        Self.generateJMenu_MyFrame.add(Self.centerJMenuItem_MyFrame)
        Self.autoDamageJMenuItem_MyFrame.setText("Damage")
        Self.generateJMenu_MyFrame.add(Self.autoDamageJMenuItem_MyFrame)
        Self.autoExplodeJMenuItem_MyFrame.setText("Explode")
        Self.autoExplodeJMenuItem_MyFrame.addMouseListener(New MyFrame_j20.jinit_MyFrame_j20(Self))
        Self.generateJMenu_MyFrame.add(Self.autoExplodeJMenuItem_MyFrame)
        Self.autoGrowJMenuItem_MyFrame.setText("Grow")
        Self.generateJMenu_MyFrame.add(Self.autoGrowJMenuItem_MyFrame)
        Self.jMenuItem1_MyFrame.setText("Mirror")
        Self.jMenuItem1_MyFrame.addActionListener(New MyFrame_j21.jinit_MyFrame_j21(Self))
        Self.generateJMenu_MyFrame.add(Self.jMenuItem1_MyFrame)
        Self.autoRotateGenerationJMenuItem_MyFrame.setText("Rotate")
        Self.autoRotateGenerationJMenuItem_MyFrame.addMouseListener(New MyFrame_j22.jinit_MyFrame_j22(Self))
        Self.generateJMenu_MyFrame.add(Self.autoRotateGenerationJMenuItem_MyFrame)
        Self.autoSheildMenuItem_MyFrame.setText("Shield")
        Self.generateJMenu_MyFrame.add(Self.autoSheildMenuItem_MyFrame)
        Self.autoShrinkJMenuItem_MyFrame.setText("Shrink")
        Self.generateJMenu_MyFrame.add(Self.autoShrinkJMenuItem_MyFrame)
        Self.menuJMenuBar_MyFrame.add(Self.generateJMenu_MyFrame)
        Self.jMenu1_MyFrame.setText("Help")
        Self.menuJMenuBar_MyFrame.add(Self.jMenu1_MyFrame)
        Self.setJMenuBar(Self.menuJMenuBar_MyFrame)
        Self.pack()
    End Method
    

    Method explodeAllJMenuItemMousePressed(evt:MouseEvent)
        Try
            MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().EXPLODE, Null)))
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "explodeAllJMenuItemMousePressed", e)
        End Try
    End Method
    

    Method autoExplodeJMenuItemMousePressed(evt:MouseEvent)
        Try
            MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().AUTOEXPLODE, Null)))
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "autoExplodeJMenuItemMousePressed", e)
        End Try
    End Method
    

    Method stopJjButtonMousePressed(evt:MouseEvent)
        Self.getSelectedWorkArea().stop()
    End Method
    

    Method playJButtonMousePressed(evt:MouseEvent)
        Self.getSelectedWorkArea().play()
    End Method
    

    Method autoRotateGenerationJMenuItemMousePressed(evt:MouseEvent)
        Self.rotateJDialog_MyFrame_t.setVisible(True)
    End Method
    

    Method zoomOutJMenuItemMousePressed(evt:MouseEvent)
        Self.getSelectedWorkArea().changeZoom(-1)
    End Method
    

    Method zoomInJMenuItemMousePressed(evt:MouseEvent)
        Self.getSelectedWorkArea().changeZoom(1)
    End Method
    

    Method openJMenuItemActionPerformed(evt:ActionEvent)
        Self.openGraphics()
    End Method
    

    Method exportJMenuItem1ActionPerformed(evt:ActionEvent)
        Self.export_()
    End Method
    

    Method saveJMenuItemMousePressed(evt:MouseEvent)
        Self.save()
    End Method
    

    Method jTabbedPaneStateChanged(evt:ChangeEvent)
        Self.updateSelectedWorkArea()
    End Method
    

    Method frameJMenuActionPerformed(evt:ActionEvent)
    End Method
    

    Method exitJMenuItemActionPerformed(evt:ActionEvent)
        JSystem_S.exit_(0)
    End Method
    

    Method newJMenuItemActionPerformed(evt:ActionEvent)
        Self.newGraphics()
    End Method
    

    Method fileJMenuActionPerformed(evt:ActionEvent)
    End Method
    

    Method exitForm(evt:WindowEvent)
        JSystem_S.exit_(0)
    End Method
    

    Method openJButtonActionPerformed(evt:ActionEvent)
        Self.openGraphics()
    End Method
    

    Method jButton2ActionPerformed(evt:ActionEvent)
        Self.newGraphics()
    End Method
    

    Method centerJMenuItemActionPerformed(evt:ActionEvent)
        Try
            MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().CENTER, Null)))
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "centerJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method saveJButtonActionPerformed(evt:ActionEvent)
        Self.save()
    End Method
    

    Method jButton1ActionPerformed(evt:ActionEvent)
        Self.export_()
    End Method
    

    Method jMenuItem1ActionPerformed(evt:ActionEvent)
        Try
            Self.getSelectedWorkArea().autoMirror()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "centerJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method onFiles(files:File[])
        Try
            Self.logUtil_t.putF("Reading: " + JR.str(files), Self, "onFiles")
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < files.Length
                Local document_l:Document = DomHelper_S.getInstance().createDocument(files[index])
                Local workAreaJPanel_l:WorkAreaJPanel = New WorkAreaJPanel.jinit_WorkAreaJPanel(New WorkAreaDom.jinit_WorkAreaDom(document_l), Self.getSize())
                workAreaJPanel_l.setLayout(New GridLayout.jinit_GridLayout(1, 1))
                Self.add(WorkAreaJPanelInterface(workAreaJPanel_l))
                    index :+ 1
                Wend
            End If
            Self.fileJDialog_MyFrame_t.setVisible(False)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "onFiles", e)
        End Try
    End Method
    

    Method newGraphics()
        Try
            Local newName:String = "graphic" + String(MyFrame_S.jc().numberOfWorkAreas)
            Local dim:Dimension = Self.getSize()
            Local newDialog:NewWorkAreaJDialog = New NewWorkAreaJDialog.jinit_NewWorkAreaJDialog(Self, False, dim, newName)
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().MENUEVENT) Then
                Self.guiLog_MyFrame_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "newJMenuItemActionPerformed", e)
            End If
        End Try
    End Method
    

    Method openGraphics()
        Try
            Self.logUtil_t.putF("Starting", Self, "openImageJMenuItemActionPerformed")
            Self.fileJDialog_MyFrame_t.setVisible(True)
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().MENUEVENT) Then
                Self.guiLog_MyFrame_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "open", e)
            End If
        End Try
    End Method
    

    Method export_()
        Try
            Local workAreaJPanel_l:WorkAreaJPanelInterface = WorkAreaJPanelInterface(Self.jTabbedPane_MyFrame_t.getSelectedComponent())
            Local file_l:File = New File.jinit_File(((MyFrame_S.jc().SAVE_PATH + "/") + workAreaJPanel_l.getName()) + Self.JAVAEXTENSION_MyFrame)
            Local document_l:Document = workAreaJPanel_l.toDocument()
            Self.logUtil_t.putF("Export: " + DomHelper_S.getInstance().toString(document_l), Self, "exportJMenuItem1ActionPerformed")
            Self.xslHelper_MyFrame_t.export_(file_l, (MyFrame_S.jc().TEMPLATE_EXPORT_PATH + "/") + Self.JAVA_TEMPLATE_MyFrame, document_l)
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().MENUEVENT) Then
                Self.guiLog_MyFrame_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "export", e)
            End If
        End Try
    End Method
    

    Method save()
        Try
            Local workAreaJPanel_l:WorkAreaJPanelInterface = WorkAreaJPanelInterface(Self.jTabbedPane_MyFrame_t.getSelectedComponent())
            DomHelper_S.getInstance().save(New File.jinit_File(((MyFrame_S.jc().SAVE_PATH + "/") + workAreaJPanel_l.getName()) + Self.SAVEEXTENSION_MyFrame), workAreaJPanel_l.toDocument())
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().MENUEVENT) Then
                Self.guiLog_MyFrame_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, Self.commonStrings_MyFrame_t.SAVE, e)
            End If
        End Try
    End Method
    

    Method onHashMap(hashMap_l:HashMap)
        Local angleIncrementInteger:JInteger = JInteger(hashMap_l.get(JInteger_S.valueOf(0)))
        Local totalRotationInteger:JInteger = JInteger(hashMap_l.get(JInteger_S.valueOf(1)))
        Self.getSelectedWorkArea().autoRotate(angleIncrementInteger.intValue(), totalRotationInteger.intValue())
    End Method
    

    Method getSelectedWorkArea:WorkAreaJPanelInterface()
        Return WorkAreaJPanelInterface(Self.jTabbedPane_MyFrame_t.getSelectedComponent())
    End Method
    

    Method updateSelectedWorkArea()
        Local numberOfTabs:Int = Self.jTabbedPane_MyFrame_t.getTabCount()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < numberOfTabs
            Local workAreaJPanel_l:WorkAreaJPanelInterface = WorkAreaJPanelInterface(Self.jTabbedPane_MyFrame_t.getComponentAt(index))
            workAreaJPanel_l.deselect()
                index :+ 1
            Wend
        End If
        Local workAreaJPanel_l:WorkAreaJPanelInterface = WorkAreaJPanelInterface(Self.jTabbedPane_MyFrame_t.getSelectedComponent())
        If workAreaJPanel_l <> Null Then
            workAreaJPanel_l.select_()
        End If
    End Method
    

    Method add(newCanvasInterface:WorkAreaJPanelInterface)
        Try
            MyFrame_S.jc().numberOfWorkAreas :+ 1
            If MyFrame_S.jc().numberOfWorkAreas = MyFrame_S.jc().MAXWORKAREAS Then
                Throw New Exception.jinit_Exception()
            End If
            Self.jTabbedPane_MyFrame_t.addTab(newCanvasInterface.getName(), JPanel(newCanvasInterface))
            Self.jTabbedPane_MyFrame_t.setSelectedComponent(JPanel(newCanvasInterface))
            Local animationThread:Thread = New Thread.jinit_Thread(Runnable(newCanvasInterface))
            animationThread.start()
            Self.updateSelectedWorkArea()
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().GRAPHICSCREATION) Then
                Self.guiLog_MyFrame_t.put(Self.commonStrings_MyFrame_t.EXCEPTION, Self, "addNewCanvas", e)
            End If
        End Try
    End Method
    

    Method keyPressed(keyEvent_l:KeyEvent)
        Self.getSelectedWorkArea().keyPressed(keyEvent_l)
    End Method
    

    Method keyReleased(keyEvent_l:KeyEvent)
    End Method
    

    Method keyTyped(keyEvent_l:KeyEvent)
    End Method
End Type

Type MyFrame_S
    Global jinst:MyFrame_S
    Field MAXWORKAREAS:Int
    Field numberOfWorkAreas:Int
    Field PATH:String
    Field SAVE_PATH:String
    Field TEMPLATE_EXPORT_PATH:String
    Field statusJLabel:JLabel

    Function jc:MyFrame_S()
        If jinst = Null Then
            jinst = New MyFrame_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXWORKAREAS = 10
        Self.numberOfWorkAreas = 0
        Self.PATH = "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
        Self.SAVE_PATH = MyFrame_S.jc().PATH + "/save"
        Self.TEMPLATE_EXPORT_PATH = MyFrame_S.jc().PATH + "/templates/export"
    End Method
    

    Function main(args:String[])
        Try
            AngleFactory_S.getInstance()
            SmallIntegerSingletonFactory_S.getInstance().init()
            New MyFrame.jinit_MyFrame().show()
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.put(CommonStrings_S.getInstance().EXCEPTION, Null, "main", e)
        End Try
    End Function
End Type

Type MyFrame_j1 Extends WindowAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j1:MyFrame_j1(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_WindowAdapter()
        Return Self
    End Method


            Method windowClosing(evt:WindowEvent)
                Self.jouter.exitForm(evt)
            End Method
End Type

Type MyFrame_j2 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j2:MyFrame_j2(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton2ActionPerformed(evt)
            End Method
End Type

Type MyFrame_j3 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j3:MyFrame_j3(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.saveJButtonActionPerformed(evt)
            End Method
End Type

Type MyFrame_j4 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j4:MyFrame_j4(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton1ActionPerformed(evt)
            End Method
End Type

Type MyFrame_j5 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j5:MyFrame_j5(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.openJButtonActionPerformed(evt)
            End Method
End Type

Type MyFrame_j6 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j6:MyFrame_j6(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.playJButtonMousePressed(evt)
            End Method
End Type

Type MyFrame_j7 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j7:MyFrame_j7(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.stopJjButtonMousePressed(evt)
            End Method
End Type

Type MyFrame_j8 Extends ChangeListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j8:MyFrame_j8(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ChangeListener()
        Return Self
    End Method


            Method stateChanged(evt:ChangeEvent)
                Self.jouter.jTabbedPaneStateChanged(evt)
            End Method
End Type

Type MyFrame_j9 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j9:MyFrame_j9(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.fileJMenuActionPerformed(evt)
            End Method
End Type

Type MyFrame_j10 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j10:MyFrame_j10(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.newJMenuItemActionPerformed(evt)
            End Method
End Type

Type MyFrame_j11 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j11:MyFrame_j11(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.openJMenuItemActionPerformed(evt)
            End Method
End Type

Type MyFrame_j12 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j12:MyFrame_j12(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.saveJMenuItemMousePressed(evt)
            End Method
End Type

Type MyFrame_j13 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j13:MyFrame_j13(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.exportJMenuItem1ActionPerformed(evt)
            End Method
End Type

Type MyFrame_j14 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j14:MyFrame_j14(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.exitJMenuItemActionPerformed(evt)
            End Method
End Type

Type MyFrame_j15 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j15:MyFrame_j15(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.zoomInJMenuItemMousePressed(evt)
            End Method
End Type

Type MyFrame_j16 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j16:MyFrame_j16(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.zoomOutJMenuItemMousePressed(evt)
            End Method
End Type

Type MyFrame_j17 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j17:MyFrame_j17(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.explodeAllJMenuItemMousePressed(evt)
            End Method
End Type

Type MyFrame_j18 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j18:MyFrame_j18(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.frameJMenuActionPerformed(evt)
            End Method
End Type

Type MyFrame_j19 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j19:MyFrame_j19(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.centerJMenuItemActionPerformed(evt)
            End Method
End Type

Type MyFrame_j20 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j20:MyFrame_j20(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.autoExplodeJMenuItemMousePressed(evt)
            End Method
End Type

Type MyFrame_j21 Extends ActionListener
    Field jouter:MyFrame

    Method jinit_MyFrame_j21:MyFrame_j21(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jMenuItem1ActionPerformed(evt)
            End Method
End Type

Type MyFrame_j22 Extends MouseAdapter
    Field jouter:MyFrame

    Method jinit_MyFrame_j22:MyFrame_j22(jouter:MyFrame)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.autoRotateGenerationJMenuItemMousePressed(evt)
            End Method
End Type

