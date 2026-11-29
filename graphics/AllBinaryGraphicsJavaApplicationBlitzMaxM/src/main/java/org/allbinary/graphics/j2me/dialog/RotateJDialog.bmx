' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.dialog
' juses JDialog LogUtil StdUtil HashMap Frame JTextField JLabel JPanel JButton WindowConstants ActionListener ActionEvent GroupLayout JShort LayoutStyle JInteger HashMapJDialogListenerInterface CommonStrings Exception EventQueue ARunnable JFrame WindowAdapter JSystem WindowEvent

Type RotateJDialog Extends JDialog
    Field logUtil_t:LogUtil
    Field hashMap_RotateJDialog_t:HashMap
    Field angleIncrementJTextField_RotateJDialog:JTextField
    Field jButton1_RotateJDialog:JButton
    Field jLabel1_RotateJDialog:JLabel
    Field jLabel2_RotateJDialog:JLabel
    Field jPanel1_RotateJDialog:JPanel
    Field totalRotationJTextField_RotateJDialog:JTextField

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RotateJDialog()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.hashMap_RotateJDialog_t = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Method jinit_RotateJDialog:RotateJDialog(parent:Frame, modal:Int)
        Self.jinit_JDialog(parent, modal)
        Self.jfields_RotateJDialog()
        Self.initComponents()
        Return Self
    End Method
    

    Method initComponents()
        Self.angleIncrementJTextField_RotateJDialog = New JTextField.jinit_JTextField()
        Self.jLabel1_RotateJDialog = New JLabel.jinit_JLabel()
        Self.totalRotationJTextField_RotateJDialog = New JTextField.jinit_JTextField()
        Self.jLabel2_RotateJDialog = New JLabel.jinit_JLabel()
        Self.jPanel1_RotateJDialog = New JPanel.jinit_JPanel()
        Self.jButton1_RotateJDialog = New JButton.jinit_JButton()
        Self.setDefaultCloseOperation(WindowConstants_S.jc().DISPOSE_ON_CLOSE)
        Self.angleIncrementJTextField_RotateJDialog.setText("36")
        Self.jLabel1_RotateJDialog.setText("Angle Increment:")
        Self.totalRotationJTextField_RotateJDialog.setText("360")
        Self.jLabel2_RotateJDialog.setText("Total Angular Rotation:")
        Self.jButton1_RotateJDialog.setText("OK")
        Self.jButton1_RotateJDialog.addActionListener(New RotateJDialog_j1.jinit_RotateJDialog_j1(Self))
        Local jPanel1Layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.jPanel1_RotateJDialog)
        Self.jPanel1_RotateJDialog.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGap(62, 62, 62).addComponent(Self.jButton1_RotateJDialog).addContainerGap(62, JShort_S.jc().MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.jButton1_RotateJDialog))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.getContentPane())
        Self.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.TRAILING).addComponent(Self.jLabel1_RotateJDialog).addComponent(Self.jLabel2_RotateJDialog)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.totalRotationJTextField_RotateJDialog, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 31, JShort_S.jc().MAX_VALUE).addComponent(Self.angleIncrementJTextField_RotateJDialog, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().PREFERRED_SIZE, 31, GroupLayout_S.jc().PREFERRED_SIZE)).addContainerGap()).addComponent(Self.jPanel1_RotateJDialog, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.angleIncrementJTextField_RotateJDialog, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel1_RotateJDialog)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.BASELINE).addComponent(Self.totalRotationJTextField_RotateJDialog, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addComponent(Self.jLabel2_RotateJDialog)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED, 16, JShort_S.jc().MAX_VALUE).addComponent(Self.jPanel1_RotateJDialog, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addContainerGap()))
        Self.pack()
    End Method
    

    Method jButton1ActionPerformed(evt:ActionEvent)
        Try
            Self.hashMap_RotateJDialog_t.put(JInteger_S.valueOf(0), JInteger_S.valueOf(Self.angleIncrementJTextField_RotateJDialog.getText()))
            Self.hashMap_RotateJDialog_t.put(JInteger_S.valueOf(1), JInteger_S.valueOf(Self.totalRotationJTextField_RotateJDialog.getText()))
            (HashMapJDialogListenerInterface(Self.getParent())).onHashMap(Self.hashMap_RotateJDialog_t)
            Self.setVisible(False)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.EXCEPTION, Self, "jButton1ActionPerformed")
        End Try
    End Method
End Type

Type RotateJDialog_S
    Global jinst:RotateJDialog_S

    Function jc:RotateJDialog_S()
        If jinst = Null Then
            jinst = New RotateJDialog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        EventQueue_S.invokeLater(New RotateJDialog_j2.jinit_RotateJDialog_j2(Null))
    End Function
End Type

Type RotateJDialog_j1 Extends ActionListener
    Field jouter:RotateJDialog

    Method jinit_RotateJDialog_j1:RotateJDialog_j1(jouter:RotateJDialog)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jButton1ActionPerformed(evt)
            End Method
End Type

Type RotateJDialog_j2 Extends ARunnable
    Field jouter:RotateJDialog

    Method jinit_RotateJDialog_j2:RotateJDialog_j2(jouter:RotateJDialog)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Local dialog:RotateJDialog = New RotateJDialog.jinit_RotateJDialog(New JFrame.jinit_JFrame(), True)
                dialog.addWindowListener(New RotateJDialog_j3.jinit_RotateJDialog_j3(Self))
                dialog.setVisible(True)
            End Method
End Type

Type RotateJDialog_j3 Extends WindowAdapter
    Field jouter:RotateJDialog

    Method jinit_RotateJDialog_j3:RotateJDialog_j3(jouter:RotateJDialog)
        Self.jouter = jouter
        Self.jinit_WindowAdapter()
        Return Self
    End Method


                    Method windowClosing(e:WindowEvent)
                        JSystem_S.exit_(0)
                    End Method
End Type

