' Generated Code Do Not Modify
' package org.allbinary.gui.dialog
' juses JDialog CloseJDialogListenerInterface Frame JButton JLabel WindowConstants ActionListener ActionEvent GroupLayout JShort EventQueue ARunnable JFrame

Type BasicTextJDialog Extends JDialog
    Field closeListenerInterface_BasicTextJDialog:CloseJDialogListenerInterface
    Field jButton1_BasicTextJDialog:JButton
    Field textJLabel_BasicTextJDialog:JLabel
    

    Method jinit_BasicTextJDialog:BasicTextJDialog(parent:Frame, modal:Int, text:String)
        Self.jinit_JDialog(parent, modal)
        Self.initComponents()
        Self.setText(text)
        Return Self
    End Method
    

    Method setText(text:String)
        Self.textJLabel_BasicTextJDialog.setText(text)
    End Method
    

    Method addCloseListener(closeListenerInterface:CloseJDialogListenerInterface)
        Self.closeListenerInterface_BasicTextJDialog = closeListenerInterface
    End Method
    

    Method jinit_BasicTextJDialog:BasicTextJDialog(text:String)
        Self.jinit_JDialog()
        Self.initComponents()
        Self.textJLabel_BasicTextJDialog.setText(text)
        Return Self
    End Method
    

    Method initComponents()
        Self.jButton1_BasicTextJDialog = New JButton.jinit_JButton()
        Self.textJLabel_BasicTextJDialog = New JLabel.jinit_JLabel()
        Self.setDefaultCloseOperation(WindowConstants_S.jc().DISPOSE_ON_CLOSE)
        Self.jButton1_BasicTextJDialog.setText("OK")
        Self.jButton1_BasicTextJDialog.addActionListener(New BasicTextJDialog_j1.jinit_BasicTextJDialog_j1(Self))
        Self.textJLabel_BasicTextJDialog.setText("No Text Set")
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.getContentPane())
        Self.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(80, 80, 80).addComponent(Self.jButton1_BasicTextJDialog)).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(Self.textJLabel_BasicTextJDialog, GroupLayout_S.jc().DEFAULT_SIZE, 184, JShort_S.jc().MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(20, 20, 20).addComponent(Self.textJLabel_BasicTextJDialog, GroupLayout_S.jc().PREFERRED_SIZE, 20, GroupLayout_S.jc().PREFERRED_SIZE).addGap(30, 30, 30).addComponent(Self.jButton1_BasicTextJDialog)))
        Self.pack()
    End Method
    

    Method jButton1ActionPerformed(evt:ActionEvent)
        Self.setVisible(False)
        If Self.closeListenerInterface_BasicTextJDialog <> Null Then
            Self.closeListenerInterface_BasicTextJDialog.onClose()
        End If
    End Method
End Type

Type BasicTextJDialog_S
    Global jinst:BasicTextJDialog_S

    Function jc:BasicTextJDialog_S()
        If jinst = Null Then
            jinst = New BasicTextJDialog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        EventQueue_S.invokeLater(New BasicTextJDialog_j2.jinit_BasicTextJDialog_j2(Null))
    End Function
End Type

Type BasicTextJDialog_j1 Extends ActionListener
    Field jouter:BasicTextJDialog

    Method jinit_BasicTextJDialog_j1:BasicTextJDialog_j1(jouter:BasicTextJDialog)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton1ActionPerformed(evt)
            End Method
End Type

Type BasicTextJDialog_j2 Extends ARunnable
    Field jouter:BasicTextJDialog

    Method jinit_BasicTextJDialog_j2:BasicTextJDialog_j2(jouter:BasicTextJDialog)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                New BasicTextJDialog.jinit_BasicTextJDialog(New JFrame.jinit_JFrame(), True, "Test").setVisible(True)
            End Method
End Type

