# AI Resume ATS - Run karne ke Steps (Windows)

## 0. Pehle ye cheezein chahiye
- **Python 3.11 ya 3.12** (python.org se install karo, installer me "Add Python to PATH" tick karna zaroori hai). Python 3.13 pe kuch packages (torch, spaCy) kabhi-kabhi error dete hain, isliye 3.11 best hai.
- Internet (pehli baar ~2-3 GB packages + models download hote hain)
- Ek free **Supabase** account aur ek free **Groq** account

## 1. Zip extract karo
`ai-resume-ats.zip` ko right-click -> Extract All. Folder kisi chhote path me rakho, jaise `D:\ai-resume-ats` (lamba path ya space wala path avoid karo).

## 2. Supabase setup (ek baar)
1. https://supabase.com pe free project banao.
2. Project Settings -> API me ye 3 cheezein copy karo: **Project URL**, **anon public key**, **service_role key**. JWT Settings me **JWT Secret** bhi.
3. SQL Editor -> New query me `supabase_setup.sql` ka poora content paste karke **Run** dabao. Isse history wali `analyses` table ban jaati hai.
4. Authentication -> Providers me **Email** on rehne do. Testing ke liye Authentication -> Sign In / Providers (Email) me "Confirm email" off kar do, taaki sign-up ke turant baad login ho jaye.
5. Google login optional hai. Nahi karna to sirf email/password use karo.

## 3. Groq key
https://console.groq.com -> API Keys -> Create key (free).

## 4. Setup chalao (ek baar)
Folder me `setup_windows.bat` pe double-click karo. Ye venv banata hai, packages install karta hai aur spaCy model download karta hai. 5-15 minute lagte hain.

Isse `.env` file bhi ban jaati hai. Use Notepad me kholo aur apni keys paste karo (quotes mat lagana):

```
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_ANON_KEY=...
SUPABASE_KEY=...        (service_role key)
SUPABASE_JWT_SECRET=...
GROQ_API_KEY=...
```

## 5. Project chalao (har baar)
Do alag windows me:
1. `run_backend.bat` double-click karo. Jab "Application startup complete" dikhe tab aage badho (pehli baar model download ki wajah se 1-2 minute lagte hain). Is window ko band mat karna.
2. `run_frontend.bat` double-click karo. Browser me http://localhost:8501 khulega.

Check: http://localhost:8000/docs khulna chahiye, aur http://localhost:8000/api/v1/health me `"status": "healthy"` aana chahiye.

## 6. Use kaise karein
Sidebar me Sign up karke login karo -> ATS Scorer -> resume (PDF/DOCX, max 5 MB) upload karo -> job description paste karo -> Analyze.

## Command se chalana ho to (Windows CMD, project folder me)
```
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python -m spacy download en_core_web_md
uvicorn backend.main:app --host 0.0.0.0 --port 8000
```
Naye CMD me:
```
venv\Scripts\activate
streamlit run frontend/streamlit_app.py
```

## Common errors aur fix
| Error | Fix |
|---|---|
| `python is not recognized` | Python dobara install karo, "Add to PATH" tick karo |
| `GROQ_API_KEY environment variable not set` | `.env` file project root me hai ya nahi dekho, key sahi paste ki ya nahi, backend restart karo |
| `Supabase is not configured` (frontend sidebar me) | `.env` me SUPABASE_URL aur SUPABASE_ANON_KEY bharo, frontend restart karo |
| `Invalid token` / `Auth not configured` | `.env` me SUPABASE_URL aur SUPABASE_JWT_SECRET bharo, backend restart karo |
| `Can't find model en_core_web_md` | venv active karke `python -m spacy download en_core_web_md` chalao |
| History save nahi hoti | `supabase_setup.sql` run kiya ya nahi, aur `SUPABASE_KEY` me service_role key hai ya nahi dekho |
| PDF report download error | Windows pe WeasyPrint ko GTK libraries chahiye. Baaki app bina iske chalta hai, sirf PDF report button kaam nahi karega. GTK3 runtime install karke fix hota hai |
| Port 8000 / 8501 busy | Purani window band karo ya `--port 8001` use karo (frontend ke liye `frontend/.streamlit/secrets.toml` me backend url badlo) |

## Dataset (sirf notebooks ke liye)
Google Sheet kholo -> File -> Download -> CSV. File ko `dataset/resumeJD_pairs.csv` naam se is folder me rakho. Web app ko dataset ki zaroorat nahi hai, sirf `jupyter notebooks/` ke liye chahiye.

Notebooks chalane ke liye alag se `pip install jupyter pandas scikit-learn matplotlib seaborn transformers torch` karna padega.
