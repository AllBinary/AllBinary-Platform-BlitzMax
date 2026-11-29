' Generated Code Do Not Modify
' package org.allbinary.gui.dialog
' juses JDialog LogUtil FileJDialogListenerInterface Frame JFileChooser WindowConstants ActionListener ActionEvent JShort File EventQueue ARunnable JFrame

Type FileJDialog Extends JDialog
    Field logUtil_t:LogUtil
    Field finishedListenerInterface_FileJDialog:FileJDialogListenerInterface
    Field jFileChooser1_FileJDialog:JFileChooser

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileJDialog()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_FileJDialog:FileJDialog()
        Self.jinit_JDialog()
        Self.jfields_FileJDialog()
        Self.initComponents()
        Self.getJFileChooser1().setMultiSelectionEnabled(True)
        Return Self
    End Method
    

    Method jinit_FileJDialog:FileJDialog(parent:Frame, modal:Int)
        Self.jinit_JDialog(parent, modal)
        Self.jfields_FileJDialog()
        Self.initComponents()
        Self.getJFileChooser1().setMultiSelectionEnabled(True)
        Return Self
    End Method
    

    Method addFinishedListener(finishedListenerInterface:FileJDialogListenerInterface)
        Self.finishedListenerInterface_FileJDialog = finishedListenerInterface
    End Method
    

    Method initComponents()
        Self.jFileChooser1_FileJDialog = New JFileChooser.jinit_JFileChooser()
        Self.setDefaultCloseOperation(WindowConstants_S.jc().DISPOSE_ON_CLOSE)
        Self.jFileChooser1_FileJDialog.addActionListener(New FileJDialog_j1.jinit_FileJDialog_j1(Self))
        Local layout_l:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.getContentPane())
        Self.getContentPane().setLayout(layout_l)
        layout_l.setHorizontalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(org_S.jc().jdesktop.layout.GroupLayout.TRAILING, layout_l.createSequentialGroup().addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE).add(Self.jFileChooser1_FileJDialog, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap()))
        layout_l.setVerticalGroup(layout_l.createParallelGroup(org_S.jc().jdesktop.layout.GroupLayout.LEADING).add(layout_l.createSequentialGroup().addContainerGap().add(Self.jFileChooser1_FileJDialog, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, org_S.jc().jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org_S.jc().jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort_S.jc().MAX_VALUE)))
        Self.pack()
    End Method
    

    Method jFileChooser1ActionPerformed(evt:ActionEvent)
        Self.logUtil_t.putF("Starting Action Command: " + JR.str(evt.getActionCommand()), Self, "ActionPerformed")
        Local files:File[] = Self.getJFileChooser1().getSelectedFiles()
        If evt.getActionCommand() = Self.getJFileChooser1().CANCEL_SELECTION Then
            Self.setVisible(False)
        End If
        If evt.getActionCommand() = Self.getJFileChooser1().APPROVE_SELECTION Then
            If (files <> Null) And (files.Length > 0) Then
                Self.finishedListenerInterface_FileJDialog.onFiles(files)
            End If
        End If
    End Method
    

    Method getJFileChooser1:JFileChooser()
        Return Self.jFileChooser1_FileJDialog
    End Method
    

    Method setJFileChooser1(jFileChooser1:JFileChooser)
        Self.jFileChooser1_FileJDialog = jFileChooser1
    End Method
End Type

Type FileJDialog_S
    Global jinst:FileJDialog_S

    Function jc:FileJDialog_S()
        If jinst = Null Then
            jinst = New FileJDialog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        EventQueue_S.invokeLater(New FileJDialog_j2.jinit_FileJDialog_j2(Null))
    End Function
End Type

Type FileJDialog_j1 Extends ActionListener
    Field jouter:FileJDialog

    Method jinit_FileJDialog_j1:FileJDialog_j1(jouter:FileJDialog)
        Self.jouter = jouter
        Self.jinit_ActionListener()
        Return Self
    End Method


            Method actionPerformed(evt:ActionEvent)
                Self.jouter.jFileChooser1ActionPerformed(evt)
            End Method
End Type

Type FileJDialog_j2 Extends ARunnable
    Field jouter:FileJDialog

    Method jinit_FileJDialog_j2:FileJDialog_j2(jouter:FileJDialog)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                New FileJDialog.jinit_FileJDialog(New JFrame.jinit_JFrame(), True).setVisible(True)
            End Method
End Type

