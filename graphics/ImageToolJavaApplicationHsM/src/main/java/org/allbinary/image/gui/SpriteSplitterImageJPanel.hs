{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
module SpriteSplitterImageJPanel (module SpriteSplitterImageJPanel, module JPanel) where

import JPanel hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, process, process_super, process_impl, initComponents, initComponents_super, initComponents_impl, writeOverOriginalJCheckBoxActionPerformed, writeOverOriginalJCheckBoxActionPerformed_super, writeOverOriginalJCheckBoxActionPerformed_impl, generateJButtonActionPerformed, generateJButtonActionPerformed_super, generateJButtonActionPerformed_impl, spriteTypeJComboBoxActionPerformed, spriteTypeJComboBoxActionPerformed_super, spriteTypeJComboBoxActionPerformed_impl, totalAnimationsJComboBoxActionPerformed, totalAnimationsJComboBoxActionPerformed_super, totalAnimationsJComboBoxActionPerformed_impl, totalFramesJComboBoxActionPerformed, totalFramesJComboBoxActionPerformed_super, totalFramesJComboBoxActionPerformed_impl, widthReductionTextFieldActionPerformed, widthReductionTextFieldActionPerformed_super, widthReductionTextFieldActionPerformed_impl, increaseWidthTextFieldActionPerformed, increaseWidthTextFieldActionPerformed_super, increaseWidthTextFieldActionPerformed_impl, getImageProcessorInput, getImageProcessorInput_super, getImageProcessorInput_impl, setImageProcessorInput, setImageProcessorInput_super, setImageProcessorInput_impl, visit, visit_super, visit_impl, logUtil, commonStrings, commonSeps, imageStrings, imageProcessorInput, result, generateJButton, heightReductionTextField, increaseHeightTextField, increaseWidthTextField, jLabel1, jLabel2, jLabel3, jLabel4, jLabel5, jLabel6, jLabel7, jLabel8, jPanel1, jPanel2, spriteTypeJComboBox, totalAnimationsJComboBox, totalFramesJComboBox, widthReductionTextField, writeOverOriginalJCheckBox)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Thread -- same package or java.lang
import qualified Graphics -- same package or java.lang
import qualified BufferedImage -- java.awt.image.BufferedImage
import qualified RenderedImage -- java.awt.image.RenderedImage
import qualified File -- java.io.File
import qualified IOException -- java.io.IOException
import qualified ImageIO -- javax.imageio.ImageIO
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ImageProcessedVisitor -- org.allbinary.media.image.ImageProcessedVisitor
import qualified ImageProcessorInput -- org.allbinary.media.image.ImageProcessorInput
import qualified ImageStrings -- org.allbinary.media.image.ImageStrings
import qualified SpriteSplitterUtil -- org.allbinary.media.image.SpriteSplitterUtil
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ActionEvent -- java.awt.event.ActionEvent
import qualified ActionListener -- java.awt.event.ActionListener
import qualified DefaultComboBoxModel -- javax.swing.DefaultComboBoxModel
import qualified GroupLayout -- javax.swing.GroupLayout
import qualified JButton -- javax.swing.JButton
import qualified JCheckBox -- javax.swing.JCheckBox
import qualified JComboBox -- javax.swing.JComboBox
import qualified JLabel -- javax.swing.JLabel
import qualified JPanel -- javax.swing.JPanel
import qualified JTextField -- javax.swing.JTextField
import qualified LayoutStyle -- javax.swing.LayoutStyle
-- import java.awt.*

default (Int, Int64, Double)

-- implements ImageProcessedVisitor
data SpriteSplitterImageJPanel = SpriteSplitterImageJPanel
    { header_ :: JavaHeader
    , base :: JPanel.JPanel
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , imageStrings :: IORef (ImageStrings.ImageStrings)
    , imageProcessorInput :: IORef (ImageProcessorInput.ImageProcessorInput)
    , result :: IORef (BufferedImage.BufferedImage)
    , generateJButton :: IORef (JButton.JButton)
    , heightReductionTextField :: IORef (JTextField.JTextField)
    , increaseHeightTextField :: IORef (JTextField.JTextField)
    , increaseWidthTextField :: IORef (JTextField.JTextField)
    , jLabel1 :: IORef (JLabel.JLabel)
    , jLabel2 :: IORef (JLabel.JLabel)
    , jLabel3 :: IORef (JLabel.JLabel)
    , jLabel4 :: IORef (JLabel.JLabel)
    , jLabel5 :: IORef (JLabel.JLabel)
    , jLabel6 :: IORef (JLabel.JLabel)
    , jLabel7 :: IORef (JLabel.JLabel)
    , jLabel8 :: IORef (JLabel.JLabel)
    , jPanel1 :: IORef (JPanel.JPanel)
    , jPanel2 :: IORef (JPanel.JPanel)
    , spriteTypeJComboBox :: IORef (JComboBox.JComboBox)
    , totalAnimationsJComboBox :: IORef (JComboBox.JComboBox)
    , totalFramesJComboBox :: IORef (JComboBox.JComboBox)
    , widthReductionTextField :: IORef (JTextField.JTextField)
    , writeOverOriginalJCheckBox :: IORef (JCheckBox.JCheckBox)
    }

instance JavaNull SpriteSplitterImageJPanel where
    javaNull = javaNullRecord "SpriteSplitterImageJPanel"

instance JavaEquals SpriteSplitterImageJPanel where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SpriteSplitterImageJPanel where
    (==) = jrecordEquals

instance JavaObjectClass SpriteSplitterImageJPanel where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.gui.SpriteSplitterImageJPanel"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (JPanel.JPanel) a => JavaFieldOf.JFieldOf n SpriteSplitterImageJPanel a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" SpriteSplitterImageJPanel a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" SpriteSplitterImageJPanel a where
    jfieldOf object = object.commonStrings

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" SpriteSplitterImageJPanel a where
    jfieldOf object = object.commonSeps

instance (a ~ (ImageStrings.ImageStrings)) => JavaFieldOf.JFieldOf "imageStrings" SpriteSplitterImageJPanel a where
    jfieldOf object = object.imageStrings

instance (a ~ (ImageProcessorInput.ImageProcessorInput)) => JavaFieldOf.JFieldOf "imageProcessorInput" SpriteSplitterImageJPanel a where
    jfieldOf object = object.imageProcessorInput

instance (a ~ (BufferedImage.BufferedImage)) => JavaFieldOf.JFieldOf "result" SpriteSplitterImageJPanel a where
    jfieldOf object = object.result

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "generateJButton" SpriteSplitterImageJPanel a where
    jfieldOf object = object.generateJButton

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "heightReductionTextField" SpriteSplitterImageJPanel a where
    jfieldOf object = object.heightReductionTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "increaseHeightTextField" SpriteSplitterImageJPanel a where
    jfieldOf object = object.increaseHeightTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "increaseWidthTextField" SpriteSplitterImageJPanel a where
    jfieldOf object = object.increaseWidthTextField

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel1" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel1

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel2" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel2

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel3" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel3

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel4" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel4

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel5" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel5

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel6" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel6

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel7" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel7

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel8" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jLabel8

instance (a ~ (JPanel.JPanel)) => JavaFieldOf.JFieldOf "jPanel1" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jPanel1

instance (a ~ (JPanel.JPanel)) => JavaFieldOf.JFieldOf "jPanel2" SpriteSplitterImageJPanel a where
    jfieldOf object = object.jPanel2

instance (a ~ (JComboBox.JComboBox)) => JavaFieldOf.JFieldOf "spriteTypeJComboBox" SpriteSplitterImageJPanel a where
    jfieldOf object = object.spriteTypeJComboBox

instance (a ~ (JComboBox.JComboBox)) => JavaFieldOf.JFieldOf "totalAnimationsJComboBox" SpriteSplitterImageJPanel a where
    jfieldOf object = object.totalAnimationsJComboBox

instance (a ~ (JComboBox.JComboBox)) => JavaFieldOf.JFieldOf "totalFramesJComboBox" SpriteSplitterImageJPanel a where
    jfieldOf object = object.totalFramesJComboBox

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "widthReductionTextField" SpriteSplitterImageJPanel a where
    jfieldOf object = object.widthReductionTextField

instance (a ~ (JCheckBox.JCheckBox)) => JavaFieldOf.JFieldOf "writeOverOriginalJCheckBox" SpriteSplitterImageJPanel a where
    jfieldOf object = object.writeOverOriginalJCheckBox

newRecord_ :: IO SpriteSplitterImageJPanel
newRecord_ = do
    base <- JPanel.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    commonSeps <- newIORef javaNull
    imageStrings <- newIORef javaNull
    imageProcessorInput <- newIORef javaNull
    result <- newIORef javaNull
    generateJButton <- newIORef javaNull
    heightReductionTextField <- newIORef javaNull
    increaseHeightTextField <- newIORef javaNull
    increaseWidthTextField <- newIORef javaNull
    jLabel1 <- newIORef javaNull
    jLabel2 <- newIORef javaNull
    jLabel3 <- newIORef javaNull
    jLabel4 <- newIORef javaNull
    jLabel5 <- newIORef javaNull
    jLabel6 <- newIORef javaNull
    jLabel7 <- newIORef javaNull
    jLabel8 <- newIORef javaNull
    jPanel1 <- newIORef javaNull
    jPanel2 <- newIORef javaNull
    spriteTypeJComboBox <- newIORef javaNull
    totalAnimationsJComboBox <- newIORef javaNull
    totalFramesJComboBox <- newIORef javaNull
    widthReductionTextField <- newIORef javaNull
    writeOverOriginalJCheckBox <- newIORef javaNull
    let this = SpriteSplitterImageJPanel header_ base logUtil commonStrings commonSeps imageStrings imageProcessorInput result generateJButton heightReductionTextField increaseHeightTextField increaseWidthTextField jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jPanel1 jPanel2 spriteTypeJComboBox totalAnimationsJComboBox totalFramesJComboBox widthReductionTextField writeOverOriginalJCheckBox
    jregisterLevel header_ this
    ImageProcessedVisitor.registerInterface_ header_
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "initComponents" (\() -> initComponents_impl this)
    jregisterMethod header_ "writeOverOriginalJCheckBoxActionPerformed" (\() -> writeOverOriginalJCheckBoxActionPerformed_impl this)
    jregisterMethod header_ "generateJButtonActionPerformed" (\() -> generateJButtonActionPerformed_impl this)
    jregisterMethod header_ "spriteTypeJComboBoxActionPerformed" (\() -> spriteTypeJComboBoxActionPerformed_impl this)
    jregisterMethod header_ "totalAnimationsJComboBoxActionPerformed" (\() -> totalAnimationsJComboBoxActionPerformed_impl this)
    jregisterMethod header_ "totalFramesJComboBoxActionPerformed" (\() -> totalFramesJComboBoxActionPerformed_impl this)
    jregisterMethod header_ "widthReductionTextFieldActionPerformed" (\() -> widthReductionTextFieldActionPerformed_impl this)
    jregisterMethod header_ "increaseWidthTextFieldActionPerformed" (\() -> increaseWidthTextFieldActionPerformed_impl this)
    jregisterMethod header_ "getImageProcessorInput" (\() -> getImageProcessorInput_impl this)
    jregisterMethod header_ "setImageProcessorInput" (\() -> setImageProcessorInput_impl this)
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    pure this

initFields_ :: SpriteSplitterImageJPanel -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.imageStrings =<< (ImageStrings.getInstance)
    pure ()

new_1 :: ImageProcessorInput.ImageProcessorInput -> IO SpriteSplitterImageJPanel
new_1 imageProcessorInput = do
    this <- newRecord_
    init_1 this imageProcessorInput
    pure this

init_1 :: SpriteSplitterImageJPanel -> ImageProcessorInput.ImageProcessorInput -> IO ()
init_1 this imageProcessorInput = do
        JPanel.init_ this.base
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (SpriteSplitterImageJPanel.initComponents this)
        jset (this).imageProcessorInput (imageProcessorInput)
        pure ()


process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: SpriteSplitterImageJPanel))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: SpriteSplitterImageJPanel))

process_impl :: SpriteSplitterImageJPanel -> IO (())
process_impl this = do
        Control.Monad.void (Thread.start ((jio (Thread.new_ >>= anonymousSpriteSplitterImageJPanel0_ this))))
        pure ()


initComponents :: (JavaObjectClass this_) => this_ -> IO (())
initComponents object_ = jmethod object_ "initComponents" (\() -> (initComponents_impl (javaCast object_ :: SpriteSplitterImageJPanel))) ()

initComponents_super :: (JavaObjectClass this_) => this_ -> IO (())
initComponents_super object_ = (initComponents_impl (javaCast object_ :: SpriteSplitterImageJPanel))

initComponents_impl :: SpriteSplitterImageJPanel -> IO (())
initComponents_impl this = do
        assignedValue <- (JCheckBox.new_)
        jset (this).writeOverOriginalJCheckBox (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).widthReductionTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel5 (assignedValue)
        assignedValue <- (JPanel.new_ >>= anonymousSpriteSplitterImageJPanel1_ this)
        jset (this).jPanel1 (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel4 (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel6 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).heightReductionTextField (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).generateJButton (assignedValue)
        assignedValue <- (JPanel.new_)
        jset (this).jPanel2 (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel1 (assignedValue)
        assignedValue <- (JComboBox.new_)
        jset (this).totalFramesJComboBox (assignedValue)
        size <- jpure (70)
        animationStringArray2 <- jpure ((jnewArray ((size - 1)) javaNull))
        forM_ [1 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex animationStringArray2 ((index - 1)) ((javaToString index))
        Control.Monad.void (JComboBox.setModel ((jget (this).totalFramesJComboBox)) (jio (DefaultComboBoxModel.new_1 animationStringArray2)))
        assignedValue <- (JLabel.new_)
        jset (this).jLabel2 (assignedValue)
        assignedValue <- (JComboBox.new_)
        jset (this).totalAnimationsJComboBox (assignedValue)
        animationStringArray <- jpure ((jnewArray ((size - 1)) javaNull))
        forM_ [1 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex animationStringArray ((index - 1)) ((javaToString index))
        Control.Monad.void (JComboBox.setModel ((jget (this).totalAnimationsJComboBox)) (jio (DefaultComboBoxModel.new_1 animationStringArray)))
        assignedValue <- (JLabel.new_)
        jset (this).jLabel3 (assignedValue)
        assignedValue <- (JComboBox.new_)
        jset (this).spriteTypeJComboBox (assignedValue)
        Control.Monad.void (JComboBox.setModel ((jget (this).spriteTypeJComboBox)) (jio (DefaultComboBoxModel.new_1 (jarrayFromList [(jget ((jio (SpriteSplitterUtil.getInstance))).dIRECTIONAL_ANIMATIONS), (jget ((jio (SpriteSplitterUtil.getInstance))).hORIZONTAL_ANIMATIONS), (jget ((jio (SpriteSplitterUtil.getInstance))).hORIZONTAL_SPRITE)]))))
        assignedValue <- (JLabel.new_)
        jset this.jLabel7 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).increaseWidthTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel8 (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).increaseHeightTextField (assignedValue)
        Control.Monad.void (JCheckBox.setText ((jget (this).writeOverOriginalJCheckBox)) "Write Over Original")
        Control.Monad.void (JCheckBox.addActionListener ((jget (this).writeOverOriginalJCheckBox)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel2_ this)))
        Control.Monad.void (JTextField.setText ((jget (this).widthReductionTextField)) (jget ((jio (CommonPhoneStrings.getInstance))).zERO))
        Control.Monad.void (JTextField.addActionListener ((jget (this).widthReductionTextField)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel3_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel5)) "Less Width:")
        Control.Monad.void (JLabel.setText ((jget (this).jLabel4)) "Results:")
        jPanel1Layout <- (GroupLayout.new_1 (jget (this).jPanel1))
        Control.Monad.void (JPanel.setLayout ((jget (this).jPanel1)) jPanel1Layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup jPanel1Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.jLabel4)))) 0 0 (Prelude.maxBound :: Int16))))))
        Control.Monad.void (GroupLayout.setVerticalGroup jPanel1Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel1Layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup jPanel1Layout))) (jget this.jLabel4)))) 0 184 (Prelude.maxBound :: Int16))))))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel6)) "Less Height:")
        Control.Monad.void (JTextField.setText ((jget (this).heightReductionTextField)) (jget ((jio (CommonPhoneStrings.getInstance))).zERO))
        Control.Monad.void (JButton.setText ((jget (this).generateJButton)) "Generate")
        Control.Monad.void (JButton.addActionListener ((jget (this).generateJButton)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel4_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel1)) "Row Total:")
        Control.Monad.void (JComboBox.setSelectedIndex ((jget (this).totalFramesJComboBox)) 1)
        Control.Monad.void (JComboBox.addActionListener ((jget (this).totalFramesJComboBox)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel5_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel2)) "Column Total :")
        Control.Monad.void (JComboBox.setSelectedIndex ((jget (this).totalAnimationsJComboBox)) 3)
        Control.Monad.void (JComboBox.addActionListener ((jget (this).totalAnimationsJComboBox)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel6_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel3)) "Type:")
        Control.Monad.void (JComboBox.addActionListener ((jget (this).spriteTypeJComboBox)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel7_ this)))
        jPanel2Layout <- (GroupLayout.new_1 (jget (this).jPanel2))
        Control.Monad.void (JPanel.setLayout ((jget (this).jPanel2)) jPanel2Layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup jPanel2Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel2Layout (jget (GroupLayout.alignment).lEADING)))) (jget (GroupLayout.alignment).tRAILING) (jio (GroupLayout.addContainerGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup jPanel2Layout)))))) (jget this.jLabel1)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.totalFramesJComboBox) (GroupLayout.pREFERRED_SIZE) 48 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel2)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.totalAnimationsJComboBox) (GroupLayout.pREFERRED_SIZE) 39 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel3)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.spriteTypeJComboBox) (GroupLayout.pREFERRED_SIZE) 172 (GroupLayout.pREFERRED_SIZE)))) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16))))))
        Control.Monad.void (GroupLayout.setVerticalGroup jPanel2Layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup jPanel2Layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup jPanel2Layout))) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup jPanel2Layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel1)))) (jget this.totalFramesJComboBox) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget this.jLabel2)))) (jget this.totalAnimationsJComboBox) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget this.jLabel3)))) (jget this.spriteTypeJComboBox) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE))))))))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel7)) "More Width:")
        Control.Monad.void (JTextField.setText ((jget (this).increaseWidthTextField)) (jget ((jio (CommonPhoneStrings.getInstance))).zERO))
        Control.Monad.void (JTextField.addActionListener ((jget (this).increaseWidthTextField)) (jio (ActionListener.new_ >>= anonymousSpriteSplitterImageJPanel8_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel8)) "More Height:")
        Control.Monad.void (JTextField.setText ((jget (this).increaseHeightTextField)) (jget ((jio (CommonPhoneStrings.getInstance))).zERO))
        layout <- (GroupLayout.new_1 this)
        Control.Monad.void (JPanel.setLayout this layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.jPanel2) (GroupLayout.pREFERRED_SIZE) 415 (Prelude.maxBound :: Int16)))) 78 78 78))))) (jio (GroupLayout.addContainerGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup layout)))))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jget this.jPanel1) (GroupLayout.dEFAULT_SIZE) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup layout))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.writeOverOriginalJCheckBox)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.generateJButton)))))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.jLabel5)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.widthReductionTextField) (GroupLayout.pREFERRED_SIZE) 41 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel6)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.heightReductionTextField) (GroupLayout.pREFERRED_SIZE) 46 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel7)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.increaseWidthTextField) (GroupLayout.pREFERRED_SIZE) 41 (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jLabel8)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.increaseHeightTextField) (GroupLayout.pREFERRED_SIZE) 46 (GroupLayout.pREFERRED_SIZE)))))))) 0 0 (Prelude.maxBound :: Int16)))))))))))))
        Control.Monad.void (GroupLayout.setVerticalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.jPanel2) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel7)))) (jget this.increaseWidthTextField) (GroupLayout.pREFERRED_SIZE) 22 (GroupLayout.pREFERRED_SIZE)))) (jget this.jLabel8)))) (jget this.increaseHeightTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel5)))) (jget this.widthReductionTextField) (GroupLayout.pREFERRED_SIZE) 22 (GroupLayout.pREFERRED_SIZE)))) (jget this.jLabel6)))) (jget this.heightReductionTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.writeOverOriginalJCheckBox)))) (jget this.generateJButton)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.jPanel1) (GroupLayout.dEFAULT_SIZE) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16))))))
        pure ()


writeOverOriginalJCheckBoxActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
writeOverOriginalJCheckBoxActionPerformed object_ a1 = jmethod object_ "writeOverOriginalJCheckBoxActionPerformed" (\() -> (writeOverOriginalJCheckBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

writeOverOriginalJCheckBoxActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
writeOverOriginalJCheckBoxActionPerformed_super object_ a1 = (writeOverOriginalJCheckBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

writeOverOriginalJCheckBoxActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
writeOverOriginalJCheckBoxActionPerformed_impl this evt = do
        pure ()


generateJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
generateJButtonActionPerformed object_ a1 = jmethod object_ "generateJButtonActionPerformed" (\() -> (generateJButtonActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

generateJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
generateJButtonActionPerformed_super object_ a1 = (generateJButtonActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

generateJButtonActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
generateJButtonActionPerformed_impl this evt = do
        Control.Monad.void (SpriteSplitterImageJPanel.process this)
        pure ()


spriteTypeJComboBoxActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
spriteTypeJComboBoxActionPerformed object_ a1 = jmethod object_ "spriteTypeJComboBoxActionPerformed" (\() -> (spriteTypeJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

spriteTypeJComboBoxActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
spriteTypeJComboBoxActionPerformed_super object_ a1 = (spriteTypeJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

spriteTypeJComboBoxActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
spriteTypeJComboBoxActionPerformed_impl this evt = do
        spriteSplitterUtil <- (SpriteSplitterUtil.getInstance)
        Control.Monad.void (JLabel.setText ((jget (this).jLabel1)) (jindex ((jget (spriteSplitterUtil).aNIMATIONS_LABELS)) ((jio (JComboBox.getSelectedIndex ((jget (this).spriteTypeJComboBox)))))))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel2)) (jindex ((jget (spriteSplitterUtil).aNIMATIONS_LABELS)) (((jio (JComboBox.getSelectedIndex ((jget (this).spriteTypeJComboBox)))) + 1))))
        pure ()


totalAnimationsJComboBoxActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
totalAnimationsJComboBoxActionPerformed object_ a1 = jmethod object_ "totalAnimationsJComboBoxActionPerformed" (\() -> (totalAnimationsJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

totalAnimationsJComboBoxActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
totalAnimationsJComboBoxActionPerformed_super object_ a1 = (totalAnimationsJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

totalAnimationsJComboBoxActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
totalAnimationsJComboBoxActionPerformed_impl this evt = do
        pure ()


totalFramesJComboBoxActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
totalFramesJComboBoxActionPerformed object_ a1 = jmethod object_ "totalFramesJComboBoxActionPerformed" (\() -> (totalFramesJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

totalFramesJComboBoxActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
totalFramesJComboBoxActionPerformed_super object_ a1 = (totalFramesJComboBoxActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

totalFramesJComboBoxActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
totalFramesJComboBoxActionPerformed_impl this evt = do
        pure ()


widthReductionTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
widthReductionTextFieldActionPerformed object_ a1 = jmethod object_ "widthReductionTextFieldActionPerformed" (\() -> (widthReductionTextFieldActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

widthReductionTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
widthReductionTextFieldActionPerformed_super object_ a1 = (widthReductionTextFieldActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

widthReductionTextFieldActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
widthReductionTextFieldActionPerformed_impl this evt = do
        pure ()


increaseWidthTextFieldActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
increaseWidthTextFieldActionPerformed object_ a1 = jmethod object_ "increaseWidthTextFieldActionPerformed" (\() -> (increaseWidthTextFieldActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

increaseWidthTextFieldActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
increaseWidthTextFieldActionPerformed_super object_ a1 = (increaseWidthTextFieldActionPerformed_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

increaseWidthTextFieldActionPerformed_impl :: SpriteSplitterImageJPanel -> ActionEvent.ActionEvent -> IO (())
increaseWidthTextFieldActionPerformed_impl this evt = do
        pure ()


getImageProcessorInput :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput object_ = jmethod object_ "getImageProcessorInput" (\() -> (getImageProcessorInput_impl (javaCast object_ :: SpriteSplitterImageJPanel))) ()

getImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_super object_ = (getImageProcessorInput_impl (javaCast object_ :: SpriteSplitterImageJPanel))

getImageProcessorInput_impl :: SpriteSplitterImageJPanel -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_impl this = do
        jpure ((jget (this).imageProcessorInput))


setImageProcessorInput :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput object_ a1 = jmethod object_ "setImageProcessorInput" (\() -> (setImageProcessorInput_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1

setImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_super object_ a1 = (setImageProcessorInput_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1

setImageProcessorInput_impl :: SpriteSplitterImageJPanel -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_impl this imageProcessorInput = do
        jset (this).imageProcessorInput (imageProcessorInput)
        pure ()


-- throws IOException
visit :: (JavaObjectClass this_) => this_ -> BufferedImage.BufferedImage -> String -> Int -> IO (())
visit object_ a1 a2 a3 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: SpriteSplitterImageJPanel))) () a1 a2 a3

visit_super :: (JavaObjectClass this_) => this_ -> BufferedImage.BufferedImage -> String -> Int -> IO (())
visit_super object_ a1 a2 a3 = (visit_impl (javaCast object_ :: SpriteSplitterImageJPanel)) a1 a2 a3

visit_impl :: SpriteSplitterImageJPanel -> BufferedImage.BufferedImage -> String -> Int -> IO (())
visit_impl this generatedBufferedImage name index = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).vISIT) this (jget ((jget (this).commonStrings)).vISIT))
        jset (this).result (generatedBufferedImage)
        Control.Monad.void (JPanel.repaint ((jio (JPanel.getParent this))))
        file <- newIORef =<< jpure ((jindex ((jio (ImageProcessorInput.getFiles ((jget (this).imageProcessorInput))))) (index)))
        when (Prelude.not (jio (JCheckBox.isSelected ((jget (this).writeOverOriginalJCheckBox))))) $ do
            filePath <- newIORef =<< (File.getAbsolutePath ((jget file)))
            extensionIndex <- jpure ((jstringIndexOf (jget filePath) (jget ((jget (this).imageStrings)).pNG_EXTENSION) 0))
            assignedValue <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (Prelude.take ((extensionIndex) - (0)) (Prelude.drop (0) (jget filePath)))))) (jget ((jget (this).commonSeps)).uNDERSCORE)))) name))) (jget ((jget (this).imageStrings)).pNG_EXTENSION)))))
            jset filePath (assignedValue)
            assignedValue <- (File.new_1 (jget filePath))
            jset file (assignedValue)
        isWritten <- (ImageIO.write (javaCast (jget (this).result) :: RenderedImage.RenderedImage) (jget ((jget this.imageStrings)).pNG) (jget file))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.appendboolean ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "File: "))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) (jget file)))))) " Wrote: "))) isWritten))))) this (jget ((jget (this).commonStrings)).rUN))
        pure ()


-- Java anonymous class new Thread() {...}
anonymousSpriteSplitterImageJPanel0_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: Thread.Thread) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousSpriteSplitterImageJPanel0_run this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel0_run (this :: SpriteSplitterImageJPanel) (anonymous_ :: Thread.Thread) = ( do
                logUtil <- (LogUtil.getInstance)
                Control.Exception.handle (\(e :: JavaException) -> do
                    Control.Monad.void (LogUtil.put logUtil (jget ((jget this.commonStrings)).eXCEPTION) anonymous_ (jget ((jget this.commonStrings)).rUN) e)
                    ) $ do
                    spriteSplitterUtil <- (SpriteSplitterUtil.getInstance)
                    spriteType <- jpure ((javaCast (jio (JComboBox.getSelectedItem ((jget this.spriteTypeJComboBox)))) :: String))
                    totalFrames <- (jparseInt (javaCast (jio (JComboBox.getSelectedItem ((jget this.totalFramesJComboBox)))) :: String))
                    totalAnimations <- (jparseInt (javaCast (jio (JComboBox.getSelectedItem ((jget this.totalAnimationsJComboBox)))) :: String))
                    widthReduction <- jpure (((jio (JTextField.getText ((jget this.widthReductionTextField))))))
                    heightReduction <- jpure (((jio (JTextField.getText ((jget this.heightReductionTextField))))))
                    increaseWidth <- jpure (((jio (JTextField.getText ((jget this.increaseWidthTextField))))))
                    increaseHeight <- jpure (((jio (JTextField.getText ((jget this.increaseHeightTextField))))))
                    Control.Monad.void (SpriteSplitterUtil.process spriteSplitterUtil (jio (SpriteSplitterImageJPanel.getImageProcessorInput this)) totalFrames totalAnimations widthReduction heightReduction increaseWidth increaseHeight spriteType (javaCast this))
                pure ()
 ) :: IO (())

-- Java anonymous class new JPanel() {...}
anonymousSpriteSplitterImageJPanel1_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: JPanel.JPanel) = do
    jregisterMethod (jheaderOf anonymous_) "paint" (\() -> anonymousSpriteSplitterImageJPanel1_paint this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel1_paint (this :: SpriteSplitterImageJPanel) (anonymous_ :: JPanel.JPanel) (graphics :: Graphics.Graphics) = ( do
                when ((jget (this).result) /= javaNull) $ do
                    Control.Monad.void (Graphics.drawImage graphics (jget (this).result) 0 0 (jio (BufferedImage.getWidth ((jget (this).result)) javaNull)) (jio (BufferedImage.getHeight ((jget (this).result)) javaNull)) javaNull)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel2_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel2_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel2_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.writeOverOriginalJCheckBoxActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel3_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel3_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel3_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.widthReductionTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel4_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel4_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel4_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.generateJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel5_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel5_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel5_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.totalFramesJComboBoxActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel6_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel6_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel6_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.totalAnimationsJComboBoxActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel7_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel7_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel7_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.spriteTypeJComboBoxActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousSpriteSplitterImageJPanel8_ (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousSpriteSplitterImageJPanel8_actionPerformed this anonymous_)
    pure anonymous_

anonymousSpriteSplitterImageJPanel8_actionPerformed (this :: SpriteSplitterImageJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (SpriteSplitterImageJPanel.increaseWidthTextFieldActionPerformed this evt)
                pure ()
 ) :: IO (())

