import './globals.css'
import { Inter, Open_Sans } from 'next/font/google'

// Font Inter (digunakan untuk base/default)
const inter = Inter({ subsets: ['latin'] })

export const metadata = {
  title: 'BKGN UMY 2025',
  description: 'Bulan Kesehatan Gigi Nasional UMY 2025',
}

// Font Open Sans (digunakan untuk custom/heading)
export const openSans = Open_Sans({
  subsets: ['latin'],
  weight: ['400', '700', '800'],
  variable: '--font-open-sans', 
});

// Layout ini hanya berisi tag html dan body dasar
export default function RootLayout({ children }) {
  return (
    // Gabungkan kelas font Inter dan variabel Open Sans pada elemen <html>
    <html lang="id" className={`${openSans.variable} ${inter.className}`}>
      <body>{children}</body>
    </html>
  )
}