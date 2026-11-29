' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses JFrame InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener LogUtil CommonStrings InputAutomationModuleConfigurations InputAutomationModuleFactoryFactory InputAutomationModuleFactoryInterface RunnableInterface Thread HelpSet URI URL JavaHelpUtil ImageIcon Exception HelpSetEvent InputAutomationConfigurationFactory InputAutomationClientInformationFactory JList InputAutomationModuleConfiguration JListSwingWorker JDialog JLabel JTabbedPane JPanel JScrollPane JList JMenuBar JMenu JMenuItem JCheckBoxMenuItem Dimension GroupLayout JShort WindowConstants WindowFocusListener WindowEvent FocusAdapter FocusEvent ListSelectionListener ListSelectionEvent ActionListener ActionEvent Desktop BasicTextJDialog DesktopBundle LogConfigTypeFactory AppUrlGlobals URLGLOBALS WebappClassLoaderInfo EventQueue ARunnable InputRobotFactory InputAutomationBundleActivatorListenerInterface InputAutomationRobotChangeEvent InputAutomationConfigurationModuleChangeEvent InputAutomationConfiguration

Type InputAutomationJFrame Extends JFrame Implements InputAutomationConfigurationModuleChangeListener, InputAutomationRobotChangeListener, HelpSetListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputAutomationModuleConfigurations_InputAutomationJFrame_t:InputAutomationModuleConfigurations
    Field inputAutomationModuleFactory_InputAutomationJFrame:InputAutomationModuleFactoryFactory
    Field inputAutomationModuleInterface_InputAutomationJFrame:InputAutomationModuleFactoryInterface
    Field runnableInterface_InputAutomationJFrame_t:RunnableInterface
    Field thread_InputAutomationJFrame_t:Thread
    Field helpSet_InputAutomationJFrame_t:HelpSet
    Field uri_InputAutomationJFrame_t:URI
    Field aboutJMenuItem_InputAutomationJFrame:JMenuItem
    Field automationModuleConfigurationJPanel_InputAutomationJFrame:JPanel
    Field gameRobotJTabbedPane_InputAutomationJFrame:JTabbedPane
    Field helpJMenuItem_InputAutomationJFrame:JMenuItem
    Field inputAutomationModuleJList_InputAutomationJFrame:JList
    Field inputAutomationModuleJPanel_InputAutomationJFrame:JPanel
    Field jScrollPane1_InputAutomationJFrame:JScrollPane
    Field mainJMenuBar_InputAutomationJFrame:JMenuBar
    Field modulesJMenuItem_InputAutomationJFrame:JMenuItem
    Field noModuleSelectedJDialog_InputAutomationJFrame:JDialog
    Field noModuleSelectedJLabel_InputAutomationJFrame:JLabel
    Field optionsJMenu_InputAutomationJFrame:JMenu
    Field processingJMenu_InputAutomationJFrame:JMenu
    Field startJMenuItem_InputAutomationJFrame:JMenuItem
    Field stopJMenuItem_InputAutomationJFrame:JMenuItem
    Field stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame:JCheckBoxMenuItem
    Field subscriptionJMenuItem_InputAutomationJFrame:JMenuItem
    Field toolsJMenu_InputAutomationJFrame:JMenu
    Field updatesJMenuItem_InputAutomationJFrame:JMenuItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationJFrame()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.inputAutomationModuleConfigurations_InputAutomationJFrame_t = New InputAutomationModuleConfigurations.jinit_InputAutomationModuleConfigurations()
        Self.uri_InputAutomationJFrame_t = New URI.jinit_URI("http://geocities.com/allbinary/")
    End Method
    

    Method jinit_InputAutomationJFrame:InputAutomationJFrame()
        Self.jinit_JFrame()
        Self.jfields_InputAutomationJFrame()
        Self.initComponents()
        Local url_l:URL = JR.className(Self).getResource("/help/Help.hs")
        Self.logUtil_t.putF("URL: " + JR.str(url_l), Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.helpSet_InputAutomationJFrame_t = JavaHelpUtil_S.getInstance().getHelpSet(url_l)
        url_l = JR.className(Self).getResource("/resources/allbinaryicon8bit.jpg")
        Local imageIcon_l:ImageIcon = New ImageIcon.jinit_ImageIcon(url_l)
        Self.setIconImage(imageIcon_l.getImage())
        Self.init()
        Return Self
    End Method
    

    Method helpSetAdded(helpSetEvent_l:HelpSetEvent)
        Self.helpSet_InputAutomationJFrame_t.add(helpSetEvent_l.getHelpSet())
    End Method
    

    Method helpSetRemoved(helpSetEvent_l:HelpSetEvent)
        Self.helpSet_InputAutomationJFrame_t.remove(helpSetEvent_l.getHelpSet())
    End Method
    

    Method init()
        Local inputAutomationConfigurationFactory_l:InputAutomationConfigurationFactory = InputAutomationConfigurationFactory_S.getInstance()
        inputAutomationConfigurationFactory_l.init(InputAutomationClientInformationFactory_S.getInstance())
        Local inputAutomationModuleConfigurationList:JList = inputAutomationConfigurationFactory_l.inputAutomationConfiguration_t.getInputAutomationModuleConfigurationList()
        If inputAutomationModuleConfigurationList = Null Then
        Else
            Self.inputAutomationModuleConfigurations_InputAutomationJFrame_t = New InputAutomationModuleConfigurations.jinit_InputAutomationModuleConfigurations(inputAutomationModuleConfigurationList)
        End If
        Self.inputAutomationModuleFactory_InputAutomationJFrame = New InputAutomationModuleFactoryFactory.jinit_InputAutomationModuleFactoryFactory(Self.inputAutomationModuleConfigurations_InputAutomationJFrame_t, Self)
        (New JListSwingWorker.jinit_JListSwingWorker(Self.inputAutomationModuleJList_InputAutomationJFrame, Self.inputAutomationModuleFactory_InputAutomationJFrame.getListModel())).execute()
        Self.gameRobotJTabbedPane_InputAutomationJFrame.setEnabledAt(1, False)
        Self.gameRobotJTabbedPane_InputAutomationJFrame.setSelectedIndex(0)
    End Method
    

    Method initComponents()
        Self.noModuleSelectedJDialog_InputAutomationJFrame = New JDialog.jinit_JDialog()
        Self.noModuleSelectedJLabel_InputAutomationJFrame = New JLabel.jinit_JLabel()
        Self.gameRobotJTabbedPane_InputAutomationJFrame = New JTabbedPane.jinit_JTabbedPane()
        Self.inputAutomationModuleJPanel_InputAutomationJFrame = New JPanel.jinit_JPanel()
        Self.jScrollPane1_InputAutomationJFrame = New JScrollPane.jinit_JScrollPane()
        Self.inputAutomationModuleJList_InputAutomationJFrame = New JList.jinit_JList()
        Self.automationModuleConfigurationJPanel_InputAutomationJFrame = New JPanel.jinit_JPanel()
        Self.mainJMenuBar_InputAutomationJFrame = New JMenuBar.jinit_JMenuBar()
        Self.processingJMenu_InputAutomationJFrame = New JMenu.jinit_JMenu()
        Self.startJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.stopJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.optionsJMenu_InputAutomationJFrame = New JMenu.jinit_JMenu()
        Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame = New JCheckBoxMenuItem.jinit_JCheckBoxMenuItem()
        Self.toolsJMenu_InputAutomationJFrame = New JMenu.jinit_JMenu()
        Self.helpJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.updatesJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.subscriptionJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.modulesJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.aboutJMenuItem_InputAutomationJFrame = New JMenuItem.jinit_JMenuItem()
        Self.noModuleSelectedJDialog_InputAutomationJFrame.setMinimumSize(New Dimension.jinit_Dimension(200, 100))
        Self.noModuleSelectedJLabel_InputAutomationJFrame.setText("Please Select A Module")
        Local noModuleSelectedJDialogLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.noModuleSelectedJDialog_InputAutomationJFrame.getContentPane())
        Self.noModuleSelectedJDialog_InputAutomationJFrame.getContentPane().setLayout(noModuleSelectedJDialogLayout)
        noModuleSelectedJDialogLayout.setHorizontalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(noModuleSelectedJDialogLayout.createSequentialGroup().addContainerGap().addComponent(Self.noModuleSelectedJLabel_InputAutomationJFrame).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        noModuleSelectedJDialogLayout.setVerticalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.noModuleSelectedJLabel_InputAutomationJFrame, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 48, JShort_S.jc().MAX_VALUE))
        Self.setDefaultCloseOperation(WindowConstants_S.jc().EXIT_ON_CLOSE)
        Self.setMinimumSize(New Dimension.jinit_Dimension(325, 215))
        Self.setResizable(False)
        Self.addWindowFocusListener(New InputAutomationJFrame_j1.jinit_InputAutomationJFrame_j1(Self))
        Self.addFocusListener(New InputAutomationJFrame_j2.jinit_InputAutomationJFrame_j2(Self))
        Self.gameRobotJTabbedPane_InputAutomationJFrame.setMinimumSize(New Dimension.jinit_Dimension(320, 200))
        Self.inputAutomationModuleJList_InputAutomationJFrame.setMinimumSize(New Dimension.jinit_Dimension(200, 0))
        Self.inputAutomationModuleJList_InputAutomationJFrame.addListSelectionListener(New InputAutomationJFrame_j3.jinit_InputAutomationJFrame_j3(Self))
        Self.jScrollPane1_InputAutomationJFrame.setViewportView(Self.inputAutomationModuleJList_InputAutomationJFrame)
        Local inputAutomationModuleJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.inputAutomationModuleJPanel_InputAutomationJFrame)
        Self.inputAutomationModuleJPanel_InputAutomationJFrame.setLayout(inputAutomationModuleJPanelLayout)
        inputAutomationModuleJPanelLayout.setHorizontalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(Self.jScrollPane1_InputAutomationJFrame, GroupLayout_S.jc().PREFERRED_SIZE, 199, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap(367, JShort_S.jc().MAX_VALUE)))
        inputAutomationModuleJPanelLayout.setVerticalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(Self.jScrollPane1_InputAutomationJFrame, GroupLayout_S.jc().PREFERRED_SIZE, 330, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap(GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        Self.gameRobotJTabbedPane_InputAutomationJFrame.addTab("Modules", Self.inputAutomationModuleJPanel_InputAutomationJFrame)
        Local automationModuleConfigurationJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.automationModuleConfigurationJPanel_InputAutomationJFrame)
        Self.automationModuleConfigurationJPanel_InputAutomationJFrame.setLayout(automationModuleConfigurationJPanelLayout)
        automationModuleConfigurationJPanelLayout.setHorizontalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 566, JShort_S.jc().MAX_VALUE))
        automationModuleConfigurationJPanelLayout.setVerticalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 334, JShort_S.jc().MAX_VALUE))
        Self.gameRobotJTabbedPane_InputAutomationJFrame.addTab("Configuration", Self.automationModuleConfigurationJPanel_InputAutomationJFrame)
        Self.processingJMenu_InputAutomationJFrame.setText("Processing")
        Self.processingJMenu_InputAutomationJFrame.setToolTipText("Set module processing state")
        Self.startJMenuItem_InputAutomationJFrame.setText(Self.commonStrings_t.START)
        Self.startJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j4.jinit_InputAutomationJFrame_j4(Self))
        Self.processingJMenu_InputAutomationJFrame.add(Self.startJMenuItem_InputAutomationJFrame)
        Self.stopJMenuItem_InputAutomationJFrame.setText("Stop")
        Self.stopJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j5.jinit_InputAutomationJFrame_j5(Self))
        Self.processingJMenu_InputAutomationJFrame.add(Self.stopJMenuItem_InputAutomationJFrame)
        Self.mainJMenuBar_InputAutomationJFrame.add(Self.processingJMenu_InputAutomationJFrame)
        Self.optionsJMenu_InputAutomationJFrame.setText("Options")
        Self.optionsJMenu_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j6.jinit_InputAutomationJFrame_j6(Self))
        Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame.setSelected(True)
        Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame.setEnabled(False)
        Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame.setLabel("Stop Module On Focus")
        Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j7.jinit_InputAutomationJFrame_j7(Self))
        Self.optionsJMenu_InputAutomationJFrame.add(Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame)
        Self.mainJMenuBar_InputAutomationJFrame.add(Self.optionsJMenu_InputAutomationJFrame)
        Self.toolsJMenu_InputAutomationJFrame.setText("Help")
        Self.helpJMenuItem_InputAutomationJFrame.setText("Help")
        Self.helpJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j8.jinit_InputAutomationJFrame_j8(Self))
        Self.toolsJMenu_InputAutomationJFrame.add(Self.helpJMenuItem_InputAutomationJFrame)
        Self.updatesJMenuItem_InputAutomationJFrame.setText("Updates")
        Self.updatesJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j9.jinit_InputAutomationJFrame_j9(Self))
        Self.toolsJMenu_InputAutomationJFrame.add(Self.updatesJMenuItem_InputAutomationJFrame)
        Self.subscriptionJMenuItem_InputAutomationJFrame.setText("Subscription")
        Self.subscriptionJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j10.jinit_InputAutomationJFrame_j10(Self))
        Self.toolsJMenu_InputAutomationJFrame.add(Self.subscriptionJMenuItem_InputAutomationJFrame)
        Self.modulesJMenuItem_InputAutomationJFrame.setText("Module Manager")
        Self.modulesJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j11.jinit_InputAutomationJFrame_j11(Self))
        Self.toolsJMenu_InputAutomationJFrame.add(Self.modulesJMenuItem_InputAutomationJFrame)
        Self.aboutJMenuItem_InputAutomationJFrame.setText("About")
        Self.aboutJMenuItem_InputAutomationJFrame.addActionListener(New InputAutomationJFrame_j12.jinit_InputAutomationJFrame_j12(Self))
        Self.toolsJMenu_InputAutomationJFrame.add(Self.aboutJMenuItem_InputAutomationJFrame)
        Self.mainJMenuBar_InputAutomationJFrame.add(Self.toolsJMenu_InputAutomationJFrame)
        Self.setJMenuBar(Self.mainJMenuBar_InputAutomationJFrame)
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.getContentPane())
        Self.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.gameRobotJTabbedPane_InputAutomationJFrame, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 571, JShort_S.jc().MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.gameRobotJTabbedPane_InputAutomationJFrame, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 359, JShort_S.jc().MAX_VALUE))
        Self.pack()
    End Method
    

    Method subscriptionJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Desktop_S.getDesktop().browse(Self.uri_InputAutomationJFrame_t)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "subscriptionJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method updatesJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Desktop_S.getDesktop().browse(Self.uri_InputAutomationJFrame_t)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "updatesJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method aboutJMenuItemActionPerformed(evt:ActionEvent)
        Local textJDialog:JDialog = New BasicTextJDialog.jinit_BasicTextJDialog("Copyright (c) 2002-2007 AllBinary")
        textJDialog.setVisible(True)
        textJDialog.setLocationRelativeTo(Self)
    End Method
    

    Method modulesJMenuItemActionPerformed(evt:ActionEvent)
        Try
            New DesktopBundle.jinit_DesktopBundle().start()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "modulesJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method helpJMenuItemActionPerformed(evt:ActionEvent)
        JavaHelpUtil_S.getInstance().show(Self.helpSet_InputAutomationJFrame_t)
    End Method
    

    Method stopOnFocusJCheckBoxMenuItemActionPerformed(evt:ActionEvent)
    End Method
    

    Method optionsJMenuActionPerformed(evt:ActionEvent)
    End Method
    

    Method formWindowLostFocus(evt:WindowEvent)
        Self.logUtil_t.putF("Nothing", Self, "focusLost")
    End Method
    

    Method formWindowGainedFocus(evt:WindowEvent)
        If Self.stopOnFocusJCheckBoxMenuItem_InputAutomationJFrame.isSelected() Then
            Self.logUtil_t.putF("Stopping", Self, "focusGained")
            If Self.runnableInterface_InputAutomationJFrame_t <> Null Then
                Self.runnableInterface_InputAutomationJFrame_t.setRunning(False)
            End If
        End If
    End Method
    

    Method formFocusLost(evt:FocusEvent)
    End Method
    

    Method formFocusGained(evt:FocusEvent)
    End Method
    

    Method inputAutomationModuleJListValueChanged(evt:ListSelectionEvent)
        Try
            Local gameAutomationRobotModuleNameString:String = String(Self.inputAutomationModuleJList_InputAutomationJFrame.getSelectedValue())
            If gameAutomationRobotModuleNameString <> Null Then
                Self.inputAutomationModuleInterface_InputAutomationJFrame = Self.inputAutomationModuleFactory_InputAutomationJFrame.getInstance(gameAutomationRobotModuleNameString)
                Self.getAutomationModuleConfigurationJPanel().removeAll()
                Local layout:GroupLayout = GroupLayout(Self.getAutomationModuleConfigurationJPanel().getLayout())
                layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 395, JShort_S.jc().MAX_VALUE).addComponent(Self.inputAutomationModuleInterface_InputAutomationJFrame.getConfigurationJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
                layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 256, JShort_S.jc().MAX_VALUE).addComponent(Self.inputAutomationModuleInterface_InputAutomationJFrame.getConfigurationJPanel(), GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE))
                Self.gameRobotJTabbedPane_InputAutomationJFrame.setEnabledAt(1, True)
                Self.logUtil_t.putF(("Setting Module: " + gameAutomationRobotModuleNameString) + " and Configuration JPanel", Self, "gameAutomationRobotModuleJListValueChanged")
            Else
                Self.logUtil_t.putF("Module name was null", Self, "gameAutomationRobotModuleJListValueChanged")
                Self.gameRobotJTabbedPane_InputAutomationJFrame.setEnabledAt(1, False)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "gameAutomationRobotModuleJListValueChanged", e)
        End Try
    End Method
    

    Method stopJMenuItemActionPerformed(evt:ActionEvent)
        If Self.runnableInterface_InputAutomationJFrame_t <> Null Then
            Self.runnableInterface_InputAutomationJFrame_t.setRunning(False)
        Else
            Self.noModuleSelectedJDialog_InputAutomationJFrame.setVisible(True)
            Self.noModuleSelectedJDialog_InputAutomationJFrame.setLocationRelativeTo(Self)
        End If
    End Method
    

    Method startJMenuItemActionPerformed(evt:ActionEvent)
        Try
            Self.logUtil_t.putF("Starting", Self, "startJMenuItemActionPerformed")
            If Self.inputAutomationModuleInterface_InputAutomationJFrame <> Null Then
                Self.runnableInterface_InputAutomationJFrame_t = Self.inputAutomationModuleInterface_InputAutomationJFrame.getInstance()
                If Self.runnableInterface_InputAutomationJFrame_t <> Null Then
                    Self.thread_InputAutomationJFrame_t = New Thread.jinit_Thread(Self.runnableInterface_InputAutomationJFrame_t)
                    Self.thread_InputAutomationJFrame_t.setPriority(Thread_S.jc().MIN_PRIORITY + 1)
                    Self.thread_InputAutomationJFrame_t.start()
                Else
                    Self.logUtil_t.putF("Runnnable was null", Self, "startJMenuItemActionPerformed")
                    Self.noModuleSelectedJDialog_InputAutomationJFrame.setVisible(True)
                    Self.noModuleSelectedJDialog_InputAutomationJFrame.setLocationRelativeTo(Self)
                End If
            Else
                Self.logUtil_t.putF("InputAutomationModuleInterface was null", Self, "startJMenuItemActionPerformed")
                Self.noModuleSelectedJDialog_InputAutomationJFrame.setVisible(True)
                Self.noModuleSelectedJDialog_InputAutomationJFrame.setLocationRelativeTo(Self)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "startJMenuItemActionPerformed", e)
        End Try
    End Method
    

    Method getAutomationModuleConfigurationJPanel:JPanel()
        Return Self.automationModuleConfigurationJPanel_InputAutomationJFrame
    End Method
    

    Method setAutomationModuleConfigurationJPanel(automationModuleConfigurationJPanel:JPanel)
        Self.automationModuleConfigurationJPanel_InputAutomationJFrame = automationModuleConfigurationJPanel
    End Method
    

    Method onAdd(inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onAdd")
            InputRobotFactory_S.getInstance().add(inputAutomationRobotChangeEvent_l.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface())
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "onAdd", e)
        End Try
    End Method
    

    Method onRemove(inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onRemove")
            InputRobotFactory_S.getInstance().add(inputAutomationRobotChangeEvent_l.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface())
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "onRemove", e)
        End Try
    End Method
    

    Method onAdd(inputAutomationConfigurationChangeEvent:InputAutomationConfigurationModuleChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onAdd")
            Self.inputAutomationModuleConfigurations_InputAutomationJFrame_t.add(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration())
            Self.init()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "onAdd", e)
        End Try
    End Method
    

    Method onRemove(inputAutomationConfigurationChangeEvent:InputAutomationConfigurationModuleChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onRemove")
            Local inputAutomationConfiguration_l:InputAutomationConfiguration = InputAutomationConfigurationFactory_S.getInstance().inputAutomationConfiguration_t
            Local inputAutomationModuleConfigurationList:JList = inputAutomationConfiguration_l.getInputAutomationModuleConfigurationList()
            If inputAutomationModuleConfigurationList = Null Then
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.putF("inputAutomationModuleConfigurationList: " + JR.str(inputAutomationModuleConfigurationList), Self, commonStrings_l.INIT)
                Throw New Exception.jinit_Exception()
            End If
            Local inputAutomationModuleConfigurations_l:InputAutomationModuleConfigurations = New InputAutomationModuleConfigurations.jinit_InputAutomationModuleConfigurations(inputAutomationConfiguration_l.getInputAutomationModuleConfigurationList())
            inputAutomationModuleConfigurations_l.remove(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration())
            Self.init()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "onRemove", e)
        End Try
    End Method
End Type

Type InputAutomationJFrame_S
    Global jinst:InputAutomationJFrame_S
    Field INPUTAUTOMATION_JFRAME:InputAutomationJFrame

    Function jc:InputAutomationJFrame_S()
        If jinst = Null Then
            jinst = New InputAutomationJFrame_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:InputAutomationJFrame()
        Return InputAutomationJFrame_S.jc().INPUTAUTOMATION_JFRAME
    End Function
    

    Function destroy()
        InputAutomationJFrame_S.jc().INPUTAUTOMATION_JFRAME.setVisible(False)
    End Function
    

    Function create(inputAutomationBundleActivatorListenerInterface_l:InputAutomationBundleActivatorListenerInterface)
        LogConfigTypeFactory_S.getInstance()
        Local appUrlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
        appUrlGlobals_l.setWebappPath("G:/mnt/bc/mydev/work_automation/automation/run/")
        URLGLOBALS_S.init(appUrlGlobals_l)
        WebappClassLoaderInfo_S.setLoader(JR.className(appUrlGlobals_l).getClassLoader())
        EventQueue_S.invokeLater(New InputAutomationJFrame_j13.jinit_InputAutomationJFrame_j13(Null, inputAutomationBundleActivatorListenerInterface_l))
    End Function
    

    Function main(args:String[])
        InputAutomationJFrame_S.create(Null)
    End Function
End Type

Type InputAutomationJFrame_j1 Extends WindowFocusListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j1:InputAutomationJFrame_j1(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_WindowFocusListener()
        Return Self
    End Method


            Method windowGainedFocus(evt:WindowEvent)
                Self.jouter.formWindowGainedFocus(evt)
            End Method


            Method windowLostFocus(evt:WindowEvent)
                Self.jouter.formWindowLostFocus(evt)
            End Method
End Type

Type InputAutomationJFrame_j2 Extends FocusAdapter
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j2:InputAutomationJFrame_j2(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_FocusAdapter()
        Return Self
    End Method


            Method focusGained(evt:FocusEvent)
                Self.jouter.formFocusGained(evt)
            End Method


            Method focusLost(evt:FocusEvent)
                Self.jouter.formFocusLost(evt)
            End Method
End Type

Type InputAutomationJFrame_j3 Extends ListSelectionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j3:InputAutomationJFrame_j3(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ListSelectionListener()
        Return Self
    End Method


            Method valueChanged(evt:ListSelectionEvent)
                Self.jouter.inputAutomationModuleJListValueChanged(evt)
            End Method
End Type

Type InputAutomationJFrame_j4 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j4:InputAutomationJFrame_j4(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.startJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j5 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j5:InputAutomationJFrame_j5(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.stopJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j6 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j6:InputAutomationJFrame_j6(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.optionsJMenuActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j7 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j7:InputAutomationJFrame_j7(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.stopOnFocusJCheckBoxMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j8 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j8:InputAutomationJFrame_j8(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.helpJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j9 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j9:InputAutomationJFrame_j9(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.updatesJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j10 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j10:InputAutomationJFrame_j10(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.subscriptionJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j11 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j11:InputAutomationJFrame_j11(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.modulesJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j12 Extends ActionListener
    Field jouter:InputAutomationJFrame

    Method jinit_InputAutomationJFrame_j12:InputAutomationJFrame_j12(jouter:InputAutomationJFrame)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.aboutJMenuItemActionPerformed(evt)
            End Method
End Type

Type InputAutomationJFrame_j13 Extends ARunnable
    Field jouter:InputAutomationJFrame
    Field inputAutomationBundleActivatorListenerInterface_l:InputAutomationBundleActivatorListenerInterface

    Method jinit_InputAutomationJFrame_j13:InputAutomationJFrame_j13(jouter:InputAutomationJFrame, inputAutomationBundleActivatorListenerInterface_l:InputAutomationBundleActivatorListenerInterface)
        Self.jouter = jouter
        Self.inputAutomationBundleActivatorListenerInterface_l = inputAutomationBundleActivatorListenerInterface_l
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Try
                    logUtil_l.putF("Running", Self, commonStrings_l.RUN)
                    InputAutomationJFrame_S.jc().INPUTAUTOMATION_JFRAME = New InputAutomationJFrame.jinit_InputAutomationJFrame()
                    InputRobotFactory_S.getInstance().addListener(InputAutomationJFrame_S.getInstance())
                    If Self.inputAutomationBundleActivatorListenerInterface_l <> Null Then
                        Self.inputAutomationBundleActivatorListenerInterface_l.registerAsService()
                        Self.inputAutomationBundleActivatorListenerInterface_l.useServices()
                    End If
                    InputAutomationJFrame_S.jc().INPUTAUTOMATION_JFRAME.setVisible(True)
                Catch e:Exception
                    logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
                End Try
            End Method
End Type

